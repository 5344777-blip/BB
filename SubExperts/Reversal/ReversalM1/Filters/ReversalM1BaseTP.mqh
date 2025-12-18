class CReversalM1BaseTP:public COptObj_BaseFilter
{
   protected: void CreateAndAdd_P1(CPositionInfo* position);
   protected: void CreateAndAdd_P2(CPositionInfo* position);

   protected: void CreateAndAdd_P1(){};
   protected: void CreateAndAdd_P2(){};
   protected: virtual void SetLevelLong();
   protected: virtual void SetLevelShort();

   protected : virtual bool Trade();
};


bool CReversalM1BaseTP::Trade()
{
   for(int i = 0; i < TotalFilter(); i++)
   {
      double weightFilter =+ At(i).GetLevelNumberForSAGON();
   }
   return true;
}


void CReversalM1BaseTP::SetLevelLong()
{
   int countLevel = 10;

   for(int i = 0; i < 10; i++)
   {
      _levelLong.Add(ExtExpert.GetBB_120_M1().Upper(1) + PointATR((int)((0.25 + 0.75 * ((double)i / (countLevel - 1))) * _optTP)));
   }
}


void CReversalM1BaseTP::SetLevelShort()
{
   int countLevel = 10;

   for(int i = 0; i < 10; i++)
   {
      _levelShort.Add(ExtExpert.GetBB_120_M1().Lower(1) - PointATR((int)((0.25 + 0.75 * ((double)i / (countLevel - 1))) * _optTP)));
   }
}


void CReversalM1BaseTP::CreateAndAdd_P1(CPositionInfo* position)
{
   int indexPosition = iBarShift(_Symbol,PERIOD_M1,position.Time());

   CArrayRed *arrayWaveBull = ExtExpert.arrayWaveBullM1;
   CRedBull *waveBull = arrayWaveBull.At(arrayWaveBull.Total() - 1);
   CArrayRed *arrayWaveBear = ExtExpert.arrayWaveBearM1;
   CRedBear *waveBear = arrayWaveBear.At(arrayWaveBear.Total() - 1);

   CArrayOrangeBull *arrayOrangeBull = ExtExpert.arrayOrangeBullM1;
   CAreaWave *lastOrangeBull = arrayOrangeBull.At(arrayOrangeBull.Total() - 1);
   CArrayOrangeBear *arrayOrangeBear = ExtExpert.arrayOrangeBearM1;
   CAreaWave *lastOrangeBear = arrayOrangeBear.At(arrayOrangeBear.Total() - 1);

   CCustomBB* bb_120M1 = ExtExpert.GetBB_120_M1();
   CCustomBB* bb_120M15 = ExtExpert.GetBB_360_M1();
   CCustomBB* BB_120H1 = ExtExpert.GetBB_480_M15();
   CCustomBB* BB_100D1 = ExtExpert.GetBB_100_D1();
   CCustomMA *MA_240 = ExtExpert.GetMA_240_M1();
   CCustomMA *MA_240M15 = ExtExpert.GetMA_240_M15();
   CCustomBB* BB_120H4 = ExtExpert.GetBB_120_H4();

   bool isSpecialBull = false;
   bool isSpecialBear = false;

   bool waveBullInto = (waveBull != NULL) ? waveBull.Into() : false;
   bool waveBearInto = (waveBear != NULL) ? waveBear.Into() : false;

   int waveBullLength = (waveBull != NULL) ? waveBull.Length() : 0;
   int waveBearLength = (waveBear != NULL) ? waveBear.Length() : 0;
   int lastOrangeBullLength = (lastOrangeBull != NULL) ? lastOrangeBull.Length() : 0;
   int lastOrangeBearLength = (lastOrangeBear != NULL) ? lastOrangeBear.Length() : 0;

   double h1Bear = 0;
   double h2Bear = 0;
   double h1Bull = 0;
   double h2Bull = 0;

   CGreenDayBullAdvanced *lastGreenDayBull = NULL;
   CGreenDayBearAdvanced *lastGreenDayBear = NULL;

   int countStopedGreenDayBull = arrayWaveBull.Total() > 0 ? (waveBullInto ? waveBull.CountStopedGreenDay(indexPosition) : 0) : 0;
   int countStopedGreenDayBear = arrayWaveBear.Total() > 0 ? (waveBearInto ? waveBear.CountStopedGreenDay(indexPosition) : 0) : 0;

   if(waveBull.TotalStopedGreenDays() > 0 && countStopedGreenDayBull >= 1)
   {
      lastGreenDayBull = waveBull.GetGreenDay(waveBull.TotalStopedGreenDays() - 1);
      isSpecialBull = lastGreenDayBull.GetContinue().IsSpecial();
      h1Bull = (lastGreenDayBull.GetIsStart() && lastGreenDayBull.GetIsFinish()) ? lastGreenDayBull.H1() : 0;
      h2Bull = (lastGreenDayBull.GetIsStart() && lastGreenDayBull.GetIsFinish()) ? lastGreenDayBull.H2() : 0;
   }

   if(waveBear.TotalStopedGreenDays() > 0 && countStopedGreenDayBear >= 1)
   {
      lastGreenDayBear = waveBear.GetGreenDay(waveBear.TotalStopedGreenDays() - 1);
      isSpecialBear = lastGreenDayBear.GetContinue().IsSpecial();
      h1Bear = (lastGreenDayBear.GetIsStart() && lastGreenDayBear.GetIsFinish()) ? lastGreenDayBear.H1() : 0;
      h2Bear = (lastGreenDayBear.GetIsStart() && lastGreenDayBear.GetIsFinish()) ? lastGreenDayBear.H2() : 0;
   }

   MqlDateTime datetimeNow;
   TimeToStruct(TimeCurrent(),datetimeNow);

   //0
   Create();
   GetLastTest1()._leftLong = BB_120H1.Upper(indexPosition) - BB_120H1.Lower(indexPosition);
   GetLastTest1()._leftShort = BB_120H1.Upper(indexPosition) - BB_120H1.Lower(indexPosition);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 800;
   GetLastTest1()._finish = 1700;

   //1
   Create();
   GetLastTest1()._leftLong = BB_120H1.Upper(indexPosition) - BB_120H1.Lower(indexPosition);
   GetLastTest1()._leftShort = BB_120H1.Upper(indexPosition) - BB_120H1.Lower(indexPosition);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 2000;
   GetLastTest1()._finish = 4000;

   //3
   Create(0);
   GetLastTest1()._leftLong = BB_120H1.CountBarsOverMiddle(1000,indexPosition);
   GetLastTest1()._leftShort = BB_120H1.CountBarsUnderMiddle(1000,indexPosition);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 200;

   //4
   Create(0);
   GetLastTest1()._leftLong = BB_120H1.CountBarsOverMiddle(400,indexPosition);
   GetLastTest1()._leftShort = BB_120H1.CountBarsUnderMiddle(400,indexPosition);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 200;

   //6
   Create(2);
   GetLastTest1()._leftLong = BB_120H1.Upper(indexPosition) - bb_120M1.Middle(indexPosition);
   GetLastTest1()._leftShort = bb_120M1.Middle(indexPosition) - BB_120H1.Lower(indexPosition);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 1000;

   //8
   Create(1);
   GetLastTest1()._leftLong = BB_120H1.CountBarsUnderLower(300,indexPosition);
   GetLastTest1()._leftShort = BB_120H1.CountBarsOverUpper(300,indexPosition);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 200;

   //9
   Create();
   GetLastTest1()._leftLong = bb_120M1.Middle(indexPosition) - BB_100D1.Middle(indexPosition);
   GetLastTest1()._leftShort = BB_100D1.Middle(indexPosition) - bb_120M1.Middle(indexPosition);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -6000;
   GetLastTest1()._finish = 6000;
   RevertSign();  

   //11
   Create();
   GetLastTest1()._leftLong = BB_120H4.Middle(10) - BB_120H4.Middle(1);
   GetLastTest1()._leftShort = BB_120H4.Middle(1) - BB_120H4.Middle(10);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -100;
   GetLastTest1()._finish = 100;
   RevertSign();  

   //12
   Create(0);
   GetLastTest1()._leftLong = BB_120H1.Lower(10) - BB_120H1.Lower(1);
   GetLastTest1()._leftShort = BB_120H1.Upper(1) - BB_120H1.Upper(10);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 400;

   //13
   Create(0);
   GetLastTest1()._leftLong = BB_120H1.Middle(1) - BB_120H1.Middle(10);
   GetLastTest1()._leftShort = BB_120H1.Middle(10) - BB_120H1.Middle(1);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 100;

   //14
   Create(-1,true);
   GetLastTest1()._leftLong = bb_120M1.Middle(indexPosition) - BB_120H1.Middle(indexPosition);
   GetLastTest1()._leftShort = BB_120H1.Middle(indexPosition) - bb_120M1.Middle(indexPosition);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 500;

   //15
   Create(2,true);
   GetLastTest1()._leftLong = BB_120H1.Upper(indexPosition) - bb_120M1.Middle(indexPosition);
   GetLastTest1()._leftShort = bb_120M1.Middle(indexPosition) - BB_120H1.Lower(indexPosition);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 600;
   GetLastTest1()._finish = 1500;
   GetLastFilter().AddLogicCondLong(BB_120H1.CountBarsOverUpper(900,indexPosition) <= 4);
   GetLastFilter().AddLogicCondShort(BB_120H1.CountBarsUnderLower(900,indexPosition) <= 4);

   //16
   Create(2,true);
   GetLastTest1()._leftLong = BB_120H1.Upper(indexPosition) - bb_120M1.Middle(indexPosition);
   GetLastTest1()._leftShort = bb_120M1.Middle(indexPosition) - BB_120H1.Lower(indexPosition);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 600;
   GetLastTest1()._finish = 1500;
   GetLastFilter().AddLogicCondLong(BB_120H1.Upper(10) - BB_120H1.Upper(1) > PointATR(40));
   GetLastFilter().AddLogicCondShort(BB_120H1.Lower(1) - BB_120H1.Lower(10) > PointATR(40));

   //19
   Create(2,true);
   GetLastTest1()._leftLong = BB_120H1.Middle(indexPosition) - bb_120M1.Middle(indexPosition);
   GetLastTest1()._leftShort = bb_120M1.Middle(indexPosition) - BB_120H1.Middle(indexPosition);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 100;
   GetLastTest1()._finish = 1000;
   GetLastFilter().AddLogicCondLong(BB_120H1.CountBarsOverMiddle(300,indexPosition) == 0);
   GetLastFilter().AddLogicCondShort(BB_120H1.CountBarsUnderMiddle(300,indexPosition) == 0);

   //20
   Create(2,true);
   GetLastTest1()._leftLong = BB_120H1.Middle(indexPosition)- bb_120M1.Middle(indexPosition);
   GetLastTest1()._leftShort = bb_120M1.Middle(indexPosition) - BB_120H1.Middle(indexPosition);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 100;
   GetLastTest1()._finish = 1200;

////////////BBH1+
////////////bb_120M15

   //20
   Create();
   GetLastTest1()._leftLong = bb_120M15.Upper(indexPosition)- bb_120M1.Middle(indexPosition);
   GetLastTest1()._leftShort = bb_120M1.Middle(indexPosition) - bb_120M15.Lower(indexPosition);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 100;
   GetLastTest1()._finish = 1500;

   //20
   Create();
   GetLastTest1()._leftLong = MA_240M15.MA(1) - bb_120M1.Middle(indexPosition);
   GetLastTest1()._leftShort = bb_120M1.Middle(indexPosition) - MA_240M15.MA(1);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 100;
   GetLastTest1()._finish = 1500;
////////////bb_120M1


   //21
   Create();
   GetLastTest1()._leftLong = bb_120M1.Upper(lastOrangeBullLength) - bb_120M1.Lower(lastOrangeBullLength);
   GetLastTest1()._leftShort = bb_120M1.Upper(lastOrangeBearLength) - bb_120M1.Lower(lastOrangeBearLength);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 600;
   GetLastTest1()._finish = 1500;

   //21
   Create();
   GetLastTest1()._leftLong = bb_120M1.Upper(lastOrangeBullLength) - bb_120M1.Lower(lastOrangeBullLength);
   GetLastTest1()._leftShort = bb_120M1.Upper(lastOrangeBearLength) - bb_120M1.Lower(lastOrangeBearLength);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 300;
   GetLastTest1()._finish = 800;

   //24
   Create(20);
   GetLastTest1()._leftLong = bb_120M1.Upper(100 + lastOrangeBullLength) - bb_120M1.Upper(lastOrangeBullLength);
   GetLastTest1()._leftShort = bb_120M1.Lower(lastOrangeBearLength) - bb_120M1.Lower(100 + lastOrangeBearLength);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 1000;

   //24
   Create(20);
   GetLastTest1()._leftLong = bb_120M1.Upper(200 + lastOrangeBullLength) - bb_120M1.Upper(lastOrangeBullLength);
   GetLastTest1()._leftShort = bb_120M1.Lower(lastOrangeBearLength) - bb_120M1.Lower(200 + lastOrangeBearLength);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 1500;


//////////SAW + ATR + KK

   //26
   Create(3);
   GetLastTest1()._leftLong = SawM1(100,lastOrangeBullLength);
   GetLastTest1()._leftShort = SawM1(100,lastOrangeBearLength);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 5;
   GetLastTest1()._finish = 8;

   //27
   Create(3);
   GetLastTest1()._leftLong = SawM1(200,lastOrangeBullLength);
   GetLastTest1()._leftShort = SawM1(200,lastOrangeBearLength);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 7;
   GetLastTest1()._finish = 12;

   //28
   Create(4);
   GetLastTest1()._leftLong = SawM1(500,lastOrangeBullLength);
   GetLastTest1()._leftShort = SawM1(500,lastOrangeBearLength);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 10;
   GetLastTest1()._finish = 20;

   //29
   Create(4);
   GetLastTest1()._leftLong = SawM1(1000,lastOrangeBullLength);
   GetLastTest1()._leftShort = SawM1(1000,lastOrangeBearLength);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 15;
   GetLastTest1()._finish = 30;

   //26
   Create(3);
   GetLastTest1()._leftLong = SawM1(100,lastOrangeBullLength);
   GetLastTest1()._leftShort = SawM1(100,lastOrangeBearLength);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 2;
   GetLastTest1()._finish = 6;

   //27
   Create(3);
   GetLastTest1()._leftLong = SawM1(200,lastOrangeBullLength);
   GetLastTest1()._leftShort = SawM1(200,lastOrangeBearLength);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 3;
   GetLastTest1()._finish = 8;

   //28
   Create(4);
   GetLastTest1()._leftLong = SawM1(500,lastOrangeBullLength);
   GetLastTest1()._leftShort = SawM1(500,lastOrangeBearLength);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 4;
   GetLastTest1()._finish = 10;

   //29
   Create(4);
   GetLastTest1()._leftLong = SawM1(1000,lastOrangeBullLength);
   GetLastTest1()._leftShort = SawM1(1000,lastOrangeBearLength);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 5;
   GetLastTest1()._finish = 10;

   //31
   Create(5);
   GetLastTest1()._leftLong = KK(50,lastOrangeBullLength,PERIOD_M1);
   GetLastTest1()._leftShort = KK(50,lastOrangeBearLength,PERIOD_M1);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1.5;
   GetLastTest1()._finish = 2;

   //31
   Create(5,true);
   GetLastTest1()._leftLong = KK(50,lastOrangeBullLength,PERIOD_M1);
   GetLastTest1()._leftShort = KK(50,lastOrangeBearLength,PERIOD_M1);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 2;
   GetLastTest1()._finish = 2.8;

   //31
   Create(5);
   GetLastTest1()._leftLong = KK(100,lastOrangeBullLength,PERIOD_M1);
   GetLastTest1()._leftShort = KK(100,lastOrangeBearLength,PERIOD_M1);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1.5;
   GetLastTest1()._finish = 2;

   //31
   Create(5,true);
   GetLastTest1()._leftLong = KK(100,lastOrangeBullLength,PERIOD_M1);
   GetLastTest1()._leftShort = KK(100,lastOrangeBearLength,PERIOD_M1);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 2;
   GetLastTest1()._finish = 2.8;

   //31
   Create(5);
   GetLastTest1()._leftLong = KK(200,lastOrangeBullLength,PERIOD_M1);
   GetLastTest1()._leftShort = KK(200,lastOrangeBearLength,PERIOD_M1);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1.5;
   GetLastTest1()._finish = 2;

   //31
   Create(5,true);
   GetLastTest1()._leftLong = KK(200,lastOrangeBullLength,PERIOD_M1);
   GetLastTest1()._leftShort = KK(200,lastOrangeBearLength,PERIOD_M1);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 2;
   GetLastTest1()._finish = 2.8;

   //20
   Create(6,true);
   GetLastTest1()._leftLong = ATR(1) / (Bar_M1(1).Close() + DBL_EPSILON) / _Point;
   GetLastTest1()._leftShort = ATR(1) / (Bar_M1(1).Close() + DBL_EPSILON) / _Point;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 800;
   GetLastTest1()._finish = 2500;

   //20
   Create(6,true);
   GetLastTest1()._leftLong = ATR(1) / (Bar_M1(1).Close() + DBL_EPSILON) / _Point;
   GetLastTest1()._leftShort = ATR(1) / (Bar_M1(1).Close() + DBL_EPSILON) / _Point;
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 400;
   GetLastTest1()._finish = 1000;

   //57
   Create(-1,true);
   GetLastTest1()._leftLong = SawM1(indexPosition,1);
   GetLastTest1()._leftShort = SawM1(indexPosition,1);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 4;
   GetLastTest1()._finish = 10;
   GetLastFilter().AddLogicCondLong(indexPosition > 50);
   GetLastFilter().AddLogicCondShort(indexPosition > 50);

   //59
   Create(-1,true);
   GetLastTest1()._leftLong = KK(indexPosition,1,PERIOD_M1);
   GetLastTest1()._leftShort = KK(indexPosition,1,PERIOD_M1);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 2;
   GetLastTest1()._finish = 3;
   GetLastFilter().AddLogicCondLong(indexPosition > 50);
   GetLastFilter().AddLogicCondShort(indexPosition > 50);

////////   /// SAW + ATR + KK
////////   /// RSI Bull Long

   //65
   Create(15);
   GetLastTest1()._leftLong = RSIHighM1(200,iLowest(_Symbol,PERIOD_M1,MODE_LOW,200 + lastOrangeBullLength));
   GetLastTest1()._leftShort = RSILowM1(200,iHighest(_Symbol,PERIOD_M1,MODE_HIGH,200 + lastOrangeBearLength));
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1.5;
   GetLastTest1()._finish = 5;

   //65
   Create(7);
   GetLastTest1()._leftLong = RSIBullM1(iLowest(_Symbol,PERIOD_M1,MODE_LOW,200 + lastOrangeBullLength),lastOrangeBullLength);
   GetLastTest1()._leftShort = RSIBearM1(iHighest(_Symbol,PERIOD_M1,MODE_HIGH,200 + lastOrangeBearLength),lastOrangeBearLength);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 2;

   //44
   Create(7);
   GetLastTest1()._leftLong = HowManyBearCandM1(50,1 + lastOrangeBullLength);
   GetLastTest1()._leftShort = HowManyBullCandM1(50,1 + lastOrangeBearLength);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 10;
   GetLastTest1()._finish = 40;

   //44
   Create(7);
   GetLastTest1()._leftLong = HowManyBearCandM1(100,1 + lastOrangeBullLength);
   GetLastTest1()._leftShort = HowManyBullCandM1(100,1 + lastOrangeBearLength);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 10;
   GetLastTest1()._finish = 80;

////////// Length

   //67
   Create(14,true);
   GetLastTest1()._leftLong = waveBullLength;
   GetLastTest1()._leftShort = waveBearLength;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 100;
   GetLastTest1()._finish = 250;
   GetLastFilter().AddLogicCondLong(waveBullInto);
   GetLastFilter().AddLogicCondShort(waveBearInto);

   //67
   Create(14,true);
   GetLastTest1()._leftLong = indexPosition;
   GetLastTest1()._leftShort = indexPosition;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 200;

   //67
   Create(14,true);
   GetLastTest1()._leftLong = lastOrangeBullLength;
   GetLastTest1()._leftShort = lastOrangeBearLength;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 220;

   //70
   Create();
   GetLastTest1()._leftLong = countStopedGreenDayBull;
   GetLastTest1()._leftShort = countStopedGreenDayBear;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 10;

   //70
   Create(15,true);
   GetLastTest1()._leftLong = lastOrangeBullLength;
   GetLastTest1()._leftShort = lastOrangeBearLength;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 10;
   GetLastTest1()._finish = 150;
   GetLastFilter().AddLogicCondLong(bb_120M1.CountBarsOverUpper(lastOrangeBullLength) <= 1);
   GetLastFilter().AddLogicCondShort(bb_120M1.CountBarsUnderLower(lastOrangeBearLength) <= 1);

   //70
   Create(15,true);
   GetLastTest1()._leftLong = lastOrangeBullLength;
   GetLastTest1()._leftShort = lastOrangeBearLength;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 10;
   GetLastTest1()._finish = 150;
   GetLastFilter().AddLogicCondLong(bb_120M15.CountBarsOverMiddle(lastOrangeBullLength) <= 1);
   GetLastFilter().AddLogicCondShort(bb_120M15.CountBarsUnderMiddle(lastOrangeBearLength) <= 1);

   //70
   Create(15,true);
   GetLastTest1()._leftLong = lastOrangeBullLength;
   GetLastTest1()._leftShort = lastOrangeBearLength;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 10;
   GetLastTest1()._finish = 150;
   GetLastFilter().AddLogicCondLong(bb_120M15.CountBarsOverUpper(lastOrangeBullLength) <= 1);
   GetLastFilter().AddLogicCondShort(bb_120M15.CountBarsUnderLower(lastOrangeBearLength) <= 1);

   //70
   Create(15,true);
   GetLastTest1()._leftLong = lastOrangeBullLength;
   GetLastTest1()._leftShort = lastOrangeBearLength;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 10;
   GetLastTest1()._finish = 150;
   GetLastFilter().AddLogicCondLong(BB_120H1.CountBarsOverMiddle(lastOrangeBullLength) <= 1);
   GetLastFilter().AddLogicCondShort(BB_120H1.CountBarsUnderMiddle(lastOrangeBearLength) <= 1);

   //70
   Create(15,true);
   GetLastTest1()._leftLong = lastOrangeBullLength;
   GetLastTest1()._leftShort = lastOrangeBearLength;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 10;
   GetLastTest1()._finish = 150;
   GetLastFilter().AddLogicCondLong(BB_120H1.CountBarsOverUpper(lastOrangeBullLength) <= 1);
   GetLastFilter().AddLogicCondShort(BB_120H1.CountBarsUnderLower(lastOrangeBearLength) <= 1);

   //77
   Create(15,true);
   GetLastTest1()._leftLong = indexPosition;
   GetLastTest1()._leftShort = indexPosition;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 200;
   GetLastFilter().AddLogicCondLong(h2Bull > 0.7 * h1Bull && h2Bull > 0 && countStopedGreenDayBull >= 3);
   GetLastFilter().AddLogicCondShort(h2Bear > 0.7 * h1Bear && h2Bear > 0 && countStopedGreenDayBear >= 3);

   //78
   Create(16);
   GetLastTest1()._leftLong = h2Bull/(h1Bull + DBL_EPSILON);
   GetLastTest1()._leftShort = h2Bear/(h1Bear + DBL_EPSILON);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 0.5;
   GetLastTest1()._finish = 1.7;
   GetLastFilter().AddLogicCondLong(h1Bull < PointATR(400) && h2Bull > 0 && countStopedGreenDayBull >= 2);
   GetLastFilter().AddLogicCondShort(h1Bear < PointATR(400) && h2Bear > 0 && countStopedGreenDayBear >= 2);

   //79
   Create(16);
   GetLastTest1()._leftLong = h2Bull/(h1Bull + DBL_EPSILON);
   GetLastTest1()._leftShort = h2Bear/(h1Bear + DBL_EPSILON);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 0.5;
   GetLastTest1()._finish = 1.7;
   GetLastFilter().AddLogicCondLong(h1Bull > PointATR(400) && h2Bull > 0 && countStopedGreenDayBull >= 2);
   GetLastFilter().AddLogicCondShort(h1Bear > PointATR(400) && h2Bear > 0 && countStopedGreenDayBear >= 2);

   //82
   Create(-1,true);
   GetLastTest1()._leftLong = datetimeNow.day_of_year;
   GetLastTest1()._leftShort = datetimeNow.day_of_year;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 347;
   GetLastTest1()._finish = 366;

   //103
   Create(-1,true);
   GetLastTest1()._leftLong = indexPosition;
   GetLastTest1()._leftShort = indexPosition;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 30;
   GetLastTest1()._finish = 150;
   GetLastFilter().AddLogicCondLong(datetimeNow.hour >= 20);
   GetLastFilter().AddLogicCondShort(datetimeNow.hour >= 20);

}


void CReversalM1BaseTP::CreateAndAdd_P2(CPositionInfo* position)
{

}
