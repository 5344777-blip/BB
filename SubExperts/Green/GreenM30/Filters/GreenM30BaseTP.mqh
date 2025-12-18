class CGreenM30BaseTP:public COptObj_BaseFilter
{
   protected: void CreateAndAdd_P1(CPositionInfo* position);
   protected: void CreateAndAdd_P2(CPositionInfo* position);

   protected: void CreateAndAdd_P1(){};
   protected: void CreateAndAdd_P2(){};
   protected: virtual void SetLevelLong();
   protected: virtual void SetLevelShort();

   protected : virtual bool Trade();
   public : virtual double GetTPForLongForSagon(CPositionInfo* position,int optTP);
   public : virtual double GetTPForShortForSagon(CPositionInfo* position,int optTP);
};


bool CGreenM30BaseTP::Trade()
{
   for(int i = 0; i < TotalFilter(); i++)
   {
      double weightFilter =+ At(i).GetLevelNumberForSAGON();
   }
   return true;
}


double CGreenM30BaseTP::GetTPForLongForSagon(CPositionInfo* position,int optTP)
{
   CCustomBB* BB = ExtExpert.GetBB_120_M15();
   CArrayRed *arrayWaveBull = ExtExpert.arrayWaveBull;
   CRedBull *waveBull = arrayWaveBull.At(arrayWaveBull.Total() - 1);
   CGreenDayBullAdvanced *GreenM30Bull = waveBull.GetGreenDay(waveBull.TotalGreenDays() - 1);
   CArea *continueGreenM30Bull = (GreenM30Bull != NULL) ? GreenM30Bull.GetContinue() : NULL;

   int continueGreenM30BullLength = (continueGreenM30Bull != NULL) ? continueGreenM30Bull.Length() : 0;

   int maxLevelNumber = (int)COptObj_BaseFilter::GetTPForLongForSagon(position, optTP);

   return(maxLevelNumber > -1)?(BB.Lower(continueGreenM30BullLength) + PointATR(maxLevelNumber * 100)): -1;
}


double CGreenM30BaseTP::GetTPForShortForSagon(CPositionInfo* position,int optTP)
{
   CCustomBB* BB = ExtExpert.GetBB_120_M15();
   CArrayRed *arrayWaveBear = ExtExpert.arrayWaveBear;
   CRedBear *waveBear = arrayWaveBear.At(arrayWaveBear.Total() - 1);
   CGreenDayBearAdvanced *GreenM30Bear = waveBear.GetGreenDay(waveBear.TotalGreenDays() - 1);
   CArea *continueGreenM30Bear = (GreenM30Bear != NULL) ? GreenM30Bear.GetContinue() : NULL;

   int continueGreenM30BearLength = (continueGreenM30Bear != NULL) ? continueGreenM30Bear.Length() : 0;

   int maxLevelNumber = (int)COptObj_BaseFilter::GetTPForShortForSagon(position, optTP);

   return(maxLevelNumber > -1)?(BB.Upper(continueGreenM30BearLength) - PointATR(maxLevelNumber * 100)): -1;
}


void CGreenM30BaseTP::SetLevelLong()
{
   int countLevel = 15;

   for(int i = 0; i < countLevel; i++)
   {
      _levelLong.Add(ExtExpert.GetBB_120_M15().Lower(1) + PointATR((int)((0.25 + 0.75 * ((double)i / (countLevel - 1))) * _optTP)));
   }
}


void CGreenM30BaseTP::SetLevelShort()
{
   int countLevel = 15;

   for(int i = 0; i < countLevel; i++)
   {
      _levelShort.Add(ExtExpert.GetBB_120_M15().Upper(1) - PointATR((int)((0.25 + 0.75 * ((double)i / (countLevel - 1))) * _optTP)));
   }
}


//void CGreenM30BaseTP::SetLevel(CPositionInfo* position)
//{
//   _thresholdLevels = 9;
//
//   CCustomBB* bb_120 = ExtExpert.GetBB_120_M15();
//   CCustomMA *MA_240 = ExtExpert.GetMA_240_M15();
//
//   CArrayRed *arrayWaveBull = ExtExpert.arrayWaveBull;
//   CRedBull *waveBull = arrayWaveBull.At(arrayWaveBull.Total() - 1);
//   CArrayRed *arrayWaveBear = ExtExpert.arrayWaveBear;
//   CRedBear *waveBear = arrayWaveBear.At(arrayWaveBear.Total() - 1);
//
//   int indexPosition = iBarShift(_Symbol,PERIOD_M15,position.Time());
//
//   _levelLong.Add(iLow(_Symbol,PERIOD_M15,waveBear.IndexLow()) + PointATR(500));
//   _levelLong.Add(iLow(_Symbol,PERIOD_M15,waveBear.IndexLow()) + PointATR(600));
//   _levelLong.Add(iLow(_Symbol,PERIOD_M15,waveBear.IndexLow()) + PointATR(700));
//   _levelLong.Add(iLow(_Symbol,PERIOD_M15,waveBear.IndexLow()) + PointATR(800));
//   _levelLong.Add(iLow(_Symbol,PERIOD_M15,waveBear.IndexLow()) + PointATR(900));
//   _levelLong.Add(iLow(_Symbol,PERIOD_M15,waveBear.IndexLow()) + PointATR(1000));
//   _levelLong.Add(iLow(_Symbol,PERIOD_M15,waveBear.IndexLow()) + PointATR(1100));
//   _levelLong.Add(iLow(_Symbol,PERIOD_M15,waveBear.IndexLow()) + PointATR(1200));
//   _levelLong.Add(iLow(_Symbol,PERIOD_M15,waveBear.IndexLow()) + PointATR(1300));
//
//   _levelLong.Add(ExtExpert.m_BB_480_M15.Middle(1) - PointATR(30));
//   _levelLong.Add(ExtExpert.m_BB_480_M15.Middle(1) + PointATR(100));
//   _levelLong.Add(ExtExpert.m_BB_480_M15.Middle(1) + PointATR(200));
//   _levelLong.Add(ExtExpert.m_BB_480_M15.Middle(1) + PointATR(300));
//   _levelLong.Add(ExtExpert.m_BB_480_M15.Middle(1) + PointATR(400));
//   _levelLong.Add(ExtExpert.m_BB_480_M15.Middle(1) + PointATR(500));
//
//   _levelLong.Add(ExtExpert.GetBB_120_M15().Upper(1) - PointATR(30));
//   _levelLong.Add(ExtExpert.GetBB_120_M15().Middle(1) - PointATR(20));
//   _levelLong.Add(MA_240.MA(1) - PointATR(20));
//
//
//   _levelShort.Add(iHigh(_Symbol,PERIOD_M15,waveBull.IndexHigh()) - PointATR(500));
//   _levelShort.Add(iHigh(_Symbol,PERIOD_M15,waveBull.IndexHigh()) - PointATR(600));
//   _levelShort.Add(iHigh(_Symbol,PERIOD_M15,waveBull.IndexHigh()) - PointATR(700));
//   _levelShort.Add(iHigh(_Symbol,PERIOD_M15,waveBull.IndexHigh()) - PointATR(800));
//   _levelShort.Add(iHigh(_Symbol,PERIOD_M15,waveBull.IndexHigh()) - PointATR(900));
//   _levelShort.Add(iHigh(_Symbol,PERIOD_M15,waveBull.IndexHigh()) - PointATR(1000));
//   _levelShort.Add(iHigh(_Symbol,PERIOD_M15,waveBull.IndexHigh()) - PointATR(1100));
//   _levelShort.Add(iHigh(_Symbol,PERIOD_M15,waveBull.IndexHigh()) - PointATR(1200));
//   _levelShort.Add(iHigh(_Symbol,PERIOD_M15,waveBull.IndexHigh()) - PointATR(1300));
//
//   _levelShort.Add(ExtExpert.m_BB_480_M15.Middle(1) + PointATR(30));
//   _levelShort.Add(ExtExpert.m_BB_480_M15.Middle(1) - PointATR(100));
//   _levelShort.Add(ExtExpert.m_BB_480_M15.Middle(1) - PointATR(200));
//   _levelShort.Add(ExtExpert.m_BB_480_M15.Middle(1) - PointATR(300));
//   _levelShort.Add(ExtExpert.m_BB_480_M15.Middle(1) - PointATR(400));
//   _levelShort.Add(ExtExpert.m_BB_480_M15.Middle(1) - PointATR(500));
//
//   _levelShort.Add(ExtExpert.GetBB_120_M15().Lower(1) + PointATR(30));
//   _levelShort.Add(ExtExpert.GetBB_120_M15().Middle(1) + PointATR(20));
//   _levelShort.Add(MA_240.MA(1) + PointATR(20));
//
//
//   _weightsForStop.Add(0);
//   _weightsForStop.Add(0);
//   _weightsForStop.Add(0);
//   _weightsForStop.Add(0);
//   _weightsForStop.Add(0);
//   _weightsForStop.Add(0);
//   _weightsForStop.Add(0);
//   _weightsForStop.Add(0);
//   _weightsForStop.Add(0);
//   _weightsForStop.Add(0);
//   _weightsForStop.Add(0);
//   _weightsForStop.Add(0);
//   _weightsForStop.Add(0);
//   _weightsForStop.Add(0);
//   _weightsForStop.Add(0);
//   _weightsForStop.Add(0);
//   _weightsForStop.Add(0);
//   _weightsForStop.Add(0);
//
////0 - 17 0 - 8
//}


void CGreenM30BaseTP::CreateAndAdd_P1(CPositionInfo* position)
{
   CCustomMA *MA_240 = ExtExpert.GetMA_240_M15();
   CCustomBB *bb_120 = ExtExpert.GetBB_120_M15();
   CCustomBB* BB_120H1 = ExtExpert.GetBB_480_M15();
   CCustomBB* BB_120H4 = ExtExpert.GetBB_120_H4();
   CCustomBB* BB_100D1 = ExtExpert.GetBB_100_D1();

   CArrayRed *arrayWaveBull = ExtExpert.arrayWaveBull;
   CRedBull *waveBull = arrayWaveBull.At(arrayWaveBull.Total() - 1);
   CArrayMABull *arrayBlueBull = waveBull.GetArrayBlue();
   CMABull *blueBull = arrayBlueBull.At(arrayBlueBull.Total() - 1);

   CArrayRed *arrayWaveBear = ExtExpert.arrayWaveBear;
   CRedBear *waveBear = arrayWaveBear.At(arrayWaveBear.Total() - 1);
   CArrayMABear *arrayBlueBear = waveBear.GetArrayBlue();
   CMABear *blueBear = arrayBlueBear.At(arrayBlueBear.Total() - 1);

   CArrayMABull *arrayGoldBull = waveBull.GetArrayGold();
   CMABull* goldBull = arrayGoldBull.At(arrayGoldBull.Total() - 1);
   CArrayMABear *arrayGoldBear = waveBear.GetArrayGold();
   CMABear* goldBear = arrayGoldBear.At(arrayGoldBear.Total() - 1);


   CArrayRed *arrayWaveBullH1 = ExtExpert.arrayWaveBullH1;
   CRedBull *waveBullH1 = arrayWaveBullH1.At(arrayWaveBullH1.Total() - 1);
   CArrayRed *arrayWaveBearH1 = ExtExpert.arrayWaveBearH1;
   CRedBear *waveBearH1 = arrayWaveBearH1.At(arrayWaveBearH1.Total() - 1);

   CArrayMABear *arrayBlueBearH1 = waveBearH1.GetArrayBlue();
   CMABear*blueBearH1 = arrayBlueBearH1.At(arrayBlueBearH1.Total() - 1);
   CArrayMABull *arrayBlueBullH1 = waveBullH1.GetArrayBlue();
   CMABull *blueBullH1 = arrayBlueBullH1.At(arrayBlueBullH1.Total() - 1);

   int waveBullLength = (waveBull != NULL) ? waveBull.Length() : 0;
   int waveBearLength = (waveBear != NULL) ? waveBear.Length() : 0;
   int blueBullLengthH1 = (blueBullH1 != NULL) ? blueBullH1.Length() : 0;
   int blueBearLengthH1= (blueBearH1 != NULL) ? blueBearH1.Length() : 0;
   int waveBullLengthH1 = (waveBullH1 != NULL) ? waveBullH1.Length() : 0;
   int waveBearLengthH1 = (waveBearH1 != NULL) ? waveBearH1.Length() : 0;

   bool blueBullIntoH1 = (blueBullH1 != NULL) ? blueBullH1.Into() : false;
   bool blueBearIntoH1 = (blueBearH1 != NULL) ? blueBearH1.Into() : false;
   bool waveBullIntoH1 = (waveBullH1 != NULL) ? waveBullH1.Into() : false;
   bool waveBearIntoH1 = (waveBearH1 != NULL) ? waveBearH1.Into() : false;

   int indexPosition = iBarShift(_Symbol,PERIOD_M15,position.Time());
   int numberBigWaveOpenBull = waveBull.GetArrayMagenta().NumberWave(indexPosition);
   int numberBigWaveOpenBear = waveBear.GetArrayMagenta().NumberWave(indexPosition);

   int trueNumberBigWaveBull = waveBull.GetArrayMagenta().At(waveBull.GetArrayMagenta().Total() - 1).TrueNumber();
   int CountStopedGreenDayBull = waveBull.CountStopedGreenDay(indexPosition);

   int trueNumberBigWaveBear = waveBear.GetArrayMagenta().At(waveBear.GetArrayMagenta().Total() - 1).TrueNumber();
   int CountStopedGreenDayBear = waveBear.CountStopedGreenDay(indexPosition);

   CGreenDayBullAdvanced *lastGreenM30DayBull = waveBull.TotalStopedGreenDays() > 0 ? waveBull.GetGreenDay(waveBull.TotalStopedGreenDays() - 1) : NULL;
   CGreenDayBearAdvanced *lastGreenM30DayBear = waveBear.TotalStopedGreenDays() > 0 ? waveBear.GetGreenDay(waveBear.TotalStopedGreenDays() - 1) : NULL;

   double totalGoldSpecialBear = 0;
   double totalGoldSpecialBull = 0;

   for(int i=0; i <= arrayGoldBear.Total() - 1;i++)
   {
      if(arrayGoldBear.At(i).IsSpecial())
         totalGoldSpecialBear = totalGoldSpecialBear + 1;
   }
   for(int i=0; i <= arrayGoldBull.Total() - 1;i++)
   {
      if(arrayGoldBull.At(i).IsSpecial())
         totalGoldSpecialBull = totalGoldSpecialBull + 1;
   }

   bool touchMALong = false;
   bool touchMAShort = false;
   for(int i = 1; i < indexPosition; i++)
   {
      if(Bar(i).High() > bb_120.Middle(i) - PointATR(30))
         touchMALong = true;
      if(Bar(i).Low() < bb_120.Middle(i) + PointATR(30))
         touchMAShort = true;
   }

   MqlDateTime datetimeNow;
   TimeToStruct(TimeCurrent(),datetimeNow);


/////BB_120H1

   //0-1
   Create(0,true);
   GetLastTest1()._leftLong = waveBearLengthH1;
   GetLastTest1()._leftShort = waveBullLengthH1;
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 50;
   GetLastTest1()._finish = 1000;
   GetLastFilter().AddLogicCondLong(arrayWaveBearH1.Total() > 0 && waveBearIntoH1);
   GetLastFilter().AddLogicCondShort(arrayWaveBullH1.Total() > 0 && waveBullIntoH1);

   //0-1
   Create(0,true);
   GetLastTest1()._leftLong = waveBullLengthH1;
   GetLastTest1()._leftShort = waveBearLengthH1;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 100;
   GetLastTest1()._finish = 2000;
   GetLastFilter().AddLogicCondLong(arrayWaveBullH1.Total() > 0 && waveBullIntoH1);
   GetLastFilter().AddLogicCondShort(arrayWaveBearH1.Total() > 0 && waveBearIntoH1);

   //2
   Create(0,true);
   GetLastTest1()._leftLong = blueBearLengthH1;
   GetLastTest1()._leftShort = blueBullLengthH1;
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 10;
   GetLastTest1()._finish = 200;
   GetLastFilter().AddLogicCondLong(arrayWaveBearH1.Total() > 0 && waveBearIntoH1 && arrayBlueBearH1.Total() > 0 && arrayBlueBearH1.Total() <= 2 && blueBearIntoH1);
   GetLastFilter().AddLogicCondShort(arrayWaveBullH1.Total() > 0 && waveBullIntoH1 && arrayBlueBullH1.Total() > 0 && arrayBlueBullH1.Total() <= 2 && blueBullIntoH1);

   //1
   Create();
   GetLastTest1()._leftLong = BB_120H1.Upper(indexPosition) - BB_120H1.Lower(indexPosition);
   GetLastTest1()._leftShort = BB_120H1.Upper(indexPosition) - BB_120H1.Lower(indexPosition);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 800;
   GetLastTest1()._finish = 3500;
   RevertSign();

   //6
   Create(2,true);
   GetLastTest1()._leftLong = BB_120H1.Lower(indexPosition) - iLow(_Symbol,PERIOD_M15,waveBear.IndexLow());
   GetLastTest1()._leftShort = iHigh(_Symbol,PERIOD_M15,waveBull.IndexHigh()) - BB_120H1.Upper(indexPosition);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 1000;
   RevertSign();  

   //8
   Create(1);
   GetLastTest1()._leftLong = BB_120H1.CountBarsUnderLower(100,indexPosition);
   GetLastTest1()._leftShort = BB_120H1.CountBarsOverUpper(100,indexPosition);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 100;

   //8
   Create(1);
   GetLastTest1()._leftLong = BB_120H1.CountBarsUnderLower(300,indexPosition);
   GetLastTest1()._leftShort = BB_120H1.CountBarsOverUpper(300,indexPosition);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 200;

   //12
   Create(0,true);
   GetLastTest1()._leftLong = BB_120H1.Lower(10 + indexPosition) - BB_120H1.Lower(indexPosition);
   GetLastTest1()._leftShort = BB_120H1.Upper(indexPosition) - BB_120H1.Upper(10 + indexPosition);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 400;

   //13
   Create(0,true);
   GetLastTest1()._leftLong = BB_120H1.Middle(10 + indexPosition) - BB_120H1.Middle(indexPosition);
   GetLastTest1()._leftShort = BB_120H1.Middle(indexPosition) - BB_120H1.Middle(10 + indexPosition);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 200;

   //14
   Create(-1,true);
   GetLastTest1()._leftLong = BB_120H1.Middle(indexPosition) - iLow(_Symbol,PERIOD_M15,waveBear.IndexLow());
   GetLastTest1()._leftShort = iHigh(_Symbol,PERIOD_M15,waveBull.IndexHigh()) - BB_120H1.Middle(indexPosition);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 2000;

////////////BBH1+
////////////bb_120


   //21
   Create();
   GetLastTest1()._leftLong = bb_120.Upper(indexPosition) - bb_120.Lower(indexPosition);
   GetLastTest1()._leftShort = bb_120.Upper(indexPosition) - bb_120.Lower(indexPosition);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 300;
   GetLastTest1()._finish = 2000;
   RevertSign();  

   //22
   Create(-1,true);
   GetLastTest1()._leftLong = MA_240.MA(indexPosition) - iLow(_Symbol,PERIOD_M15,waveBear.IndexLow());
   GetLastTest1()._leftShort = iHigh(_Symbol,PERIOD_M15,waveBull.IndexHigh()) - MA_240.MA(indexPosition);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 2000;
   RevertSign();  

   //24
   Create();
   GetLastTest1()._leftLong = bb_120.Lower(5 + indexPosition) - bb_120.Lower(indexPosition);
   GetLastTest1()._leftShort = bb_120.Upper(indexPosition) - bb_120.Upper(5 + indexPosition);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 300;

   //25
   Create();
   GetLastTest1()._leftLong = bb_120.IndexTouchUpperBottom();
   GetLastTest1()._leftShort = bb_120.IndexTouchLowerTop();
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 10;
   GetLastTest1()._finish = 200;

////////////MA_240
//////////SAW + ATR + KK

   //26
   Create(3);
   GetLastTest1()._leftLong = Saw(100,indexPosition);
   GetLastTest1()._leftShort = Saw(100,indexPosition);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 5;
   GetLastTest1()._finish = 8;

   //27
   Create(3);
   GetLastTest1()._leftLong = Saw(200,indexPosition);
   GetLastTest1()._leftShort = Saw(200,indexPosition);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 7;
   GetLastTest1()._finish = 12;

   //28
   Create(4);
   GetLastTest1()._leftLong = Saw(500,indexPosition);
   GetLastTest1()._leftShort = Saw(500,indexPosition);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 10;
   GetLastTest1()._finish = 20;

   //29
   Create(4);
   GetLastTest1()._leftLong = Saw(1000,indexPosition);
   GetLastTest1()._leftShort = Saw(1000,indexPosition);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 15;
   GetLastTest1()._finish = 30;

   //26
   Create(3);
   GetLastTest1()._leftLong = Saw(100,indexPosition);
   GetLastTest1()._leftShort = Saw(100,indexPosition);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 2;
   GetLastTest1()._finish = 6;

   //27
   Create(3);
   GetLastTest1()._leftLong = Saw(200,indexPosition);
   GetLastTest1()._leftShort = Saw(200,indexPosition);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 3;
   GetLastTest1()._finish = 8;

   //28
   Create(4);
   GetLastTest1()._leftLong = Saw(500,indexPosition);
   GetLastTest1()._leftShort = Saw(500,indexPosition);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 4;
   GetLastTest1()._finish = 10;

   //29
   Create(4);
   GetLastTest1()._leftLong = Saw(1000,indexPosition);
   GetLastTest1()._leftShort = Saw(1000,indexPosition);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 5;
   GetLastTest1()._finish = 10;

   //31
   Create(5,true);
   GetLastTest1()._leftLong = KK(50,indexPosition,PERIOD_M15);
   GetLastTest1()._leftShort = KK(50,indexPosition,PERIOD_M15);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1.5;
   GetLastTest1()._finish = 2;

   //31
   Create(5,true);
   GetLastTest1()._leftLong = KK(50,indexPosition,PERIOD_M15);
   GetLastTest1()._leftShort = KK(50,indexPosition,PERIOD_M15);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 2;
   GetLastTest1()._finish = 2.8;

   //31
   Create(5,true);
   GetLastTest1()._leftLong = KK(100,indexPosition,PERIOD_M15);
   GetLastTest1()._leftShort = KK(100,indexPosition,PERIOD_M15);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1.5;
   GetLastTest1()._finish = 2;

   //31
   Create(5,true);
   GetLastTest1()._leftLong = KK(100,indexPosition,PERIOD_M15);
   GetLastTest1()._leftShort = KK(100,indexPosition,PERIOD_M15);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 2;
   GetLastTest1()._finish = 2.8;

   //31
   Create(5,true);
   GetLastTest1()._leftLong = KK(200,indexPosition,PERIOD_M15);
   GetLastTest1()._leftShort = KK(200,indexPosition,PERIOD_M15);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1.5;
   GetLastTest1()._finish = 2;

   //31
   Create(5,true);
   GetLastTest1()._leftLong = KK(200,indexPosition,PERIOD_M15);
   GetLastTest1()._leftShort = KK(200,indexPosition,PERIOD_M15);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 2;
   GetLastTest1()._finish = 2.8;

   //20
   Create(6,true);
   GetLastTest1()._leftLong = ATR(1) / (Bar(1).Close() + DBL_EPSILON) / _Point;
   GetLastTest1()._leftShort = ATR(1) / (Bar(1).Close() + DBL_EPSILON) / _Point;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 800;
   GetLastTest1()._finish = 2500;

   //20
   Create(6,true);
   GetLastTest1()._leftLong = ATR(1) / (Bar(1).Close() + DBL_EPSILON) / _Point;
   GetLastTest1()._leftShort = ATR(1) / (Bar(1).Close() + DBL_EPSILON) / _Point;
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 400;
   GetLastTest1()._finish = 1000;

   //28
   Create(-1,true);
   GetLastTest1()._leftLong = Saw(waveBear.IndexLow(),1);
   GetLastTest1()._leftShort = Saw(waveBull.IndexHigh(),1);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 2;
   GetLastTest1()._finish = 10;
   GetLastFilter().AddLogicCondLong(indexPosition > 50);
   GetLastFilter().AddLogicCondShort(indexPosition > 50);

   //59
   Create(-1,true);
   GetLastTest1()._leftLong = KK(indexPosition,1,PERIOD_M15);
   GetLastTest1()._leftShort = KK(indexPosition,1,PERIOD_M15);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 2;
   GetLastTest1()._finish = 3;
   GetLastFilter().AddLogicCondLong(indexPosition > 50);
   GetLastFilter().AddLogicCondShort(indexPosition > 50);


////////   /// SAW + ATR + KK
////////   /// RSI Bull Long

   //39
   Create(7);
   GetLastTest1()._leftLong = RSITouchBBHigh(2);
   GetLastTest1()._leftShort = RSITouchBBLow(2);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1.5;
   GetLastTest1()._finish = 6;

   //39
   Create(7);
   GetLastTest1()._leftLong = RSITouchMA120High(2);
   GetLastTest1()._leftShort = RSITouchMA120Low(2);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1.5;
   GetLastTest1()._finish = 6;

   //39
   Create(7);
   GetLastTest1()._leftLong = RSIHigh(40,waveBear.IndexLow());
   GetLastTest1()._leftShort = RSILow(40,waveBull.IndexHigh());
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 2;
   GetLastTest1()._finish = 10;

   //39
   Create(7);
   GetLastTest1()._leftLong = RSIHigh(20,waveBear.IndexLow());
   GetLastTest1()._leftShort = RSILow(20,waveBull.IndexHigh());
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 2;
   GetLastTest1()._finish = 10;

////////   /// RSI Bull Long
////////   /// RSI Bear Long

   //43
   Create(7);
   GetLastTest1()._leftLong = HowManyBearCand(30,indexPosition);
   GetLastTest1()._leftShort = HowManyBullCand(30,indexPosition);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 10;
   GetLastTest1()._finish = 30;

   //44
   Create(7);
   GetLastTest1()._leftLong = HowManyBearCand(50,indexPosition);
   GetLastTest1()._leftShort = HowManyBullCand(50,indexPosition);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 10;
   GetLastTest1()._finish = 40;

////////// Length

   //47
   Create(9,true);
   GetLastTest1()._leftLong = waveBear.TotalGreenDays();
   GetLastTest1()._leftShort = waveBull.TotalGreenDays();
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 10;

   //52
   Create(9,true);
   GetLastTest1()._leftLong = waveBearLength;
   GetLastTest1()._leftShort = waveBullLength;
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 50;
   GetLastTest1()._finish = 1000;

   //54
   Create(9,true);
   GetLastTest1()._leftLong = waveBear.Height();
   GetLastTest1()._leftShort = waveBull.Height();
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 400;
   GetLastTest1()._finish = 2000;

   //83
   Create(15,true);
   GetLastTest1()._leftLong = waveBear.IndexLow();
   GetLastTest1()._leftShort = waveBull.IndexHigh();
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 20;
   GetLastTest1()._finish = 100;
   GetLastFilter().AddLogicCondLong(!touchMALong);
   GetLastFilter().AddLogicCondShort(!touchMAShort);

   //84
   Create(15,true);
   GetLastTest1()._leftLong = waveBear.IndexLow();
   GetLastTest1()._leftShort = waveBull.IndexHigh();
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 20;
   GetLastTest1()._finish = 100;
   GetLastFilter().AddLogicCondLong(bb_120.CountBarsOverMiddle(indexPosition,1) <= 1);
   GetLastFilter().AddLogicCondShort(bb_120.CountBarsUnderMiddle(indexPosition,1) <= 1);

   //84
   Create(15,true);
   GetLastTest1()._leftLong = waveBear.IndexLow();
   GetLastTest1()._leftShort = waveBull.IndexHigh();
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 20;
   GetLastTest1()._finish = 100;
   GetLastFilter().AddLogicCondLong(bb_120.CountBarsOverMiddle(indexPosition,1) <= 1 && trueNumberBigWaveBear == 1);
   GetLastFilter().AddLogicCondShort(bb_120.CountBarsUnderMiddle(indexPosition,1) <= 1 && trueNumberBigWaveBull == 1);

   //85
   Create(15,true);
   GetLastTest1()._leftLong = waveBear.IndexLow();
   GetLastTest1()._leftShort = waveBull.IndexHigh();
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 50;
   GetLastTest1()._finish = 100;
   GetLastFilter().AddLogicCondLong(MA_240.CountBarsOverMA(indexPosition,1) <= 1);
   GetLastFilter().AddLogicCondShort(MA_240.CountBarsUnderMA(indexPosition,1) <= 1);

   //19
   Create(15,true);
   GetLastTest1()._leftLong = waveBear.IndexLow();
   GetLastTest1()._leftShort = waveBull.IndexHigh();
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 50;
   GetLastTest1()._finish = 150;
   GetLastFilter().AddLogicCondLong(BB_120H1.CountBarsOverMiddle(indexPosition,1) == 0);
   GetLastFilter().AddLogicCondShort(BB_120H1.CountBarsUnderMiddle(indexPosition,1) == 0);

   //19
   Create(15,true);
   GetLastTest1()._leftLong = waveBear.IndexLow();
   GetLastTest1()._leftShort = waveBull.IndexHigh();
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 50;
   GetLastTest1()._finish = 150;
   GetLastFilter().AddLogicCondLong(BB_120H1.CountBarsOverUpper(indexPosition,1) == 0);
   GetLastFilter().AddLogicCondShort(BB_120H1.CountBarsUnderLower(indexPosition,1) == 0);

   //55
   Create(9);
   GetLastTest1()._leftLong = bb_120.Lower(waveBearLength) - iLow(_Symbol,PERIOD_M15,waveBear.IndexLow());
   GetLastTest1()._leftShort = iHigh(_Symbol,PERIOD_M15,waveBull.IndexHigh()) - bb_120.Upper(waveBullLength);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 400;
   GetLastTest1()._finish = 5000;
   RevertSign();

   //62
   Create(9);
   GetLastTest1()._leftLong = trueNumberBigWaveBear;
   GetLastTest1()._leftShort = trueNumberBigWaveBull;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 10;
   RevertSign();

   //64
   Create(13);
   GetLastTest1()._leftLong = waveBear.NewZIndex();
   GetLastTest1()._leftShort = waveBull.NewZIndex();
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 10;

   //65
   Create(13,true);
   GetLastTest1()._leftLong = waveBear.ZIndex();
   GetLastTest1()._leftShort = waveBull.ZIndex();
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 10;

   //66
   Create(13,true);
   GetLastTest1()._leftLong = waveBearLength;
   GetLastTest1()._leftShort = waveBullLength;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 1000;
   GetLastFilter().AddLogicCondLong(waveBear.NewZIndex() >= 3);
   GetLastFilter().AddLogicCondShort(waveBull.NewZIndex() >= 3);

   //67
   Create(14,true);
   GetLastTest1()._leftLong = indexPosition;
   GetLastTest1()._leftShort = indexPosition;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 150;

   //68
   Create(14,true);
   GetLastTest1()._leftLong = indexPosition;
   GetLastTest1()._leftShort = indexPosition;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 100;
   GetLastFilter().AddLogicCondLong(waveBear.NewZIndex() >= 3);
   GetLastFilter().AddLogicCondShort(waveBull.NewZIndex() >= 3);

   //82
   Create(-1,true);
   GetLastTest1()._leftLong = datetimeNow.day_of_year;
   GetLastTest1()._leftShort = datetimeNow.day_of_year;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 347;
   GetLastTest1()._finish = 366;

//0-64
}


void CGreenM30BaseTP::CreateAndAdd_P2(CPositionInfo* position)
{
   CCustomMA *MA_240 = ExtExpert.GetMA_240_M15();
   CCustomBB *bb_120 = ExtExpert.GetBB_120_M15();
   CCustomBB* BB_120H1 = ExtExpert.GetBB_480_M15();
   
   CArrayRed *arrayWaveBull = ExtExpert.arrayWaveBull;
   CRedBull *waveBull = arrayWaveBull.At(arrayWaveBull.Total() - 1);

   CArrayRed *arrayWaveBear = ExtExpert.arrayWaveBear;
   CRedBear *waveBear = arrayWaveBear.At(arrayWaveBear.Total() - 1);

   int indexPosition = iBarShift(_Symbol,PERIOD_M15,position.Time());

}
