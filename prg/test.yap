
use "lib/debug.yap"


seq Meta
{
	LOG_INC_OLD = Bool::FALSE,
	LOG_INC_NEW = Bool::TRUE,
}

fn inc(old)
{
	put new = old + 1;

	ctc Meta::LOG_INC_OLD { print("inc old: %d\n", [old]); }
	ctc Meta::LOG_INC_NEW { print("inc new: %d\n", [new]); }

	return new;
}


fn main()
{
	inc(5);
	inc(3);
}



