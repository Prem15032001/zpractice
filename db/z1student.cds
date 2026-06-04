namespace zstu ;
entity student  {
    key stuid : UUID;
    stuname : String(50);
    age : Integer;
    gender : String(10);
    skills : String(50);
    status : Boolean;

}