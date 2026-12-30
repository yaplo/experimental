

seq Ast::Ctc
{
	COND, // Ast::Expr
	BODY, // Ast::Block
}


fn Ast::Ctc::Parse(stream)
{
	put node = Chunk::New(Ast::Ctc);
	Lex::Expect(stream, "ctc");
	put node.Ast::Ctc::COND = Ast::Expr::Parse(stream);
	put node.Ast::Ctc::BODY = Ast::Block::Parse(stream);
	return node;
}

fn Ast::Ctc::Resolve(node, ctx)
{
	Ast::Expr::Resolve (node.Ast::Ctc::COND, ctx);
	Ast::Block::Resolve(node.Ast::Ctc::BODY, ctx);
}

fn Ast::Ctc::Collect(node, ctx)
{
	Ast::Block::Collect(node.Ast::Ctc::BODY, ctx);
}

fn Ast::Ctc::Compile(node, ctx)
{
	put value = Ast::Expr::Eval(node.Ast::Ctc::COND, ctx);
	jump skip ~ Bool::Not(value);

	Ast::Block::Compile(node.Ast::Ctc::BODY, ctx);
		
lab skip;
}


