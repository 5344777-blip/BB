bool CheskForWorkTime(string startT,string stopT)
{
   if(iTime(Symbol(),PERIOD_M5,0)>StringToTime(startT) && iTime(Symbol(),PERIOD_M5,0)<StringToTime(stopT))
      return(true);
   return (false);
}
