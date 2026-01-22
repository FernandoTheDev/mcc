module tokens;

enum TokenKind : ubyte {
    // keywords
    Return,

    // literals
    Identifier, // azAZ_
    String, // "char*"
    Char, // '\0'
    Numeric, // (it will be a generic token by default, and can range from short to ulong)
    Float, // 0.0F
    Double, // 0.0
    
    // symbols
    SemiColon, // ;
    Colon, // :
    Comma, // ,
    LParen, // (
    RParen, // )
    LBrace, // {
    RBrace, // }
    LBracket, // [
    RBracket, // ]
    Plus, // +
    PlusPlus, // ++
    Minus, // -
    MinusMinus, // --
    Star, // *
    Slash, // /
    Modulo, // %

    // end of file
    Eof
}

struct LocLine {
    uint offset; // start or end
    uint line;
}

struct Loc {
    LocLine start;
    LocLine end;
}

union TokenValue {
    int i32;
    long i64;
    char** str;
}

struct Token
{
    TokenKind kind;
    Loc loc;
}
