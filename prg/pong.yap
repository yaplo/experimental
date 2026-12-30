use "lib/syscall.yap"
use "lib/mem.yap"
use "lib/chunk.yap"


seq Config
{
	SCREEN_WIDTH  = 800,
	SCREEN_HEIGHT = 450,
}

fn disable_glibc_brk_fuckshit()
{
	// we need glibc to NOT touch the
	// program break, because that's
	// where our Chunk heap lives.
 
	?mallopt(
		0-3, // M_MMAP_THRESHOLD
		0,
	);

	?mallopt(
		0-1, // M_TRIM_THRESHOLD
		0-1,
	);
}

fn cstr(qstr)
{
	put len  = Str::Len(qstr);
	put bstr = Chunk::New(len);
	Mem::ToBytes(bstr, qstr, len);
	return bstr;
}

fn RayColor2PBVObject(r, g, b, a)
{
	return
		(r      ) |
		(g << 8 ) |
		(b << 16) |
		(a << 24) ;
}


fn main()
{
	disable_glibc_brk_fuckshit();

	//?SetTraceLogLevel(10);

	put RAYWHITE  = RayColor2PBVObject(245, 245, 245, 255);
	put BLACK     = RayColor2PBVObject(  0,   0,   0, 255);

	?InitWindow(
		Config::SCREEN_WIDTH,
		Config::SCREEN_HEIGHT,
		cstr("pong"),
	);

	?SetTargetFPS(60);

	put vx = #0.0;
	put vy = #0.0;

	put px = Float::FromInt(Config::SCREEN_WIDTH  / 2);
	put py = Float::FromInt(Config::SCREEN_HEIGHT / 2);

	put ymax = Float::FromInt(Config::SCREEN_HEIGHT) ~- #50.0;

	lab loop;
		jump done ~ ?WindowShouldClose();

		put vy = vy ~+ #0.03;

		put px = px ~+ vx;
		put py = py ~+ vy;

		?BeginDrawing();
			?ClearBackground(RAYWHITE);
			?LoadXMM0(Float::ToHalf(#50.0));
			?DrawCircle(Float::ToInt(px), Float::ToInt(py), BLACK);
		?EndDrawing();

		jump skip_bounce ~ py ~< ymax;
			print("bounce\n");
			put vy = vy ~* #-1.0;
			put py = ymax ~- #0.5;
		lab skip_bounce;


		jump loop;
	lab done;


	?CloseWindow();
}




