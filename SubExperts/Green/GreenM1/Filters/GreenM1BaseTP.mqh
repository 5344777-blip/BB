class CGreenM1BaseTP:public COptObj_BaseFilter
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


bool CGreenM1BaseTP::Trade()
{
   for(int i = 0; i < TotalFilter(); i++)
   {
      double weightFilter =+ At(i).GetLevelNumberForSAGON();
   }
   return true;
}


double CGreenM1BaseTP::GetTPForLongForSagon(CPositionInfo* position,int optTP)
{
   CCustomBB* BBM1 = ExtExpert.GetBB_120_M1();
   CArrayRed *arrayWaveBullM1 = ExtExpert.arrayWaveBullM1;
   CRedBull *waveBullM1 = arrayWaveBullM1.At(arrayWaveBullM1.Total() - 1);
   CGreenDayBullAdvanced *greenBullM1 = waveBullM1.GetGreenDay(waveBullM1.TotalGreenDays() - 1);
   CArea *continueGreenBullM1 = (greenBullM1 != NULL) ? greenBullM1.GetContinue() : NULL;

   int continueGreenBullLengthM1 = (continueGreenBullM1 != NULL) ? continueGreenBullM1.Length() : 0;

   int maxLevelNumber = (int)COptObj_BaseFilter::GetTPForLongForSagon(position, optTP);

   return(maxLevelNumber > -1)?(BBM1.Lower(continueGreenBullLengthM1) + PointATR(maxLevelNumber * 100)): -1;
}


double CGreenM1BaseTP::GetTPForShortForSagon(CPositionInfo* position,int optTP)
{
   CCustomBB* BBM1 = ExtExpert.GetBB_120_M1();
   CArrayRed *arrayWaveBearM1 = ExtExpert.arrayWaveBearM1;
   CRedBear *waveBearM1 = arrayWaveBearM1.At(arrayWaveBearM1.Total() - 1);
   CGreenDayBearAdvanced *greenBearM1 = waveBearM1.GetGreenDay(waveBearM1.TotalGreenDays() - 1);
   CArea *continueGreenBearM1 = (greenBearM1 != NULL) ? greenBearM1.GetContinue() : NULL;
   
   int continueGreenBearLengthM1 = (continueGreenBearM1 != NULL) ? continueGreenBearM1.Length() : 0;

   int maxLevelNumber = (int)COptObj_BaseFilter::GetTPForShortForSagon(position, optTP);

   return(maxLevelNumber > -1)?(BBM1.Upper(continueGreenBearLengthM1) - PointATR(maxLevelNumber * 100)): -1;
}


void CGreenM1BaseTP::SetLevelLong()
{
   int countLevel = 15;

   for(int i = 0; i < countLevel; i++)
   {
      _levelLong.Add(ExtExpert.GetBB_120_M1().Lower(1) + PointATR((int)((0.25 + 0.75 * ((double)i / (countLevel - 1))) * _optTP)));
   }
}


void CGreenM1BaseTP::SetLevelShort()
{
   int countLevel = 15;

   for(int i = 0; i < countLevel; i++)
   {
      _levelShort.Add(ExtExpert.GetBB_120_M1().Upper(1) - PointATR((int)((0.25 + 0.75 * ((double)i / (countLevel - 1))) * _optTP)));
   }
}


//void CGreenM1BaseTP::SetLevel(CPositionInfo* position)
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


void CGreenM1BaseTP::CreateAndAdd_P1(CPositionInfo* position)
{
   CCustomBB* bb_120M1 = ExtExpert.GetBB_120_M1();
   CCustomBB* BB_120H1 = ExtExpert.GetBB_480_M15();
   CCustomBB* BB_100D1 = ExtExpert.GetBB_100_D1();
   CCustomBB *bb_120_M5 = ExtExpert.GetBB_120_M5();
   CCustomMA *MA_240M1 = ExtExpert.GetMA_240_M1();
   CCustomBB* BB_120H4 = ExtExpert.GetBB_120_H4();
   CCustomBB* BB_120_M1 = ExtExpert.GetBB_120_M1();

   CArrayRed *arrayWaveBullM15 = ExtExpert.arrayWaveBull;
   CRedBull *waveBullM15 = arrayWaveBullM15.At(arrayWaveBullM15.Total() - 1);
   CArrayRed *arrayWaveBearM15 = ExtExpert.arrayWaveBear;
   CRedBear *waveBearM15 = arrayWaveBearM15.At(arrayWaveBearM15.Total() - 1);

   CGreenDayBearAdvanced *greenBearM15 = waveBearM15.GetGreenDay(waveBearM15.TotalGreenDays() - 1);
   CGreenDayBullAdvanced *greenBullM15 = waveBullM15.GetGreenDay(waveBullM15.TotalGreenDays() - 1);

   CArea *continueGreenBearM15 = (greenBearM15 != NULL) ? greenBearM15.GetContinue() : NULL;
   CArea *continueGreenBullM15 = (greenBullM15 != NULL) ? greenBullM15.GetContinue() : NULL;

   CMagentaBull* lastMagentaBullM15 = waveBullM15.GetArrayMagenta().At(waveBullM15.GetArrayMagenta().Total() - 1);
   CMagentaBear* lastMagentaBearM15 = waveBearM15.GetArrayMagenta().At(waveBearM15.GetArrayMagenta().Total() - 1);

   CArrayRed *arrayWaveBullM1 = ExtExpert.arrayWaveBullM1;
   CRedBull *waveBullM1 = arrayWaveBullM1.At(arrayWaveBullM1.Total() - 1);
   CArrayRed *arrayWaveBearM1 = ExtExpert.arrayWaveBearM1;
   CRedBear *waveBearM1 = arrayWaveBearM1.At(arrayWaveBearM1.Total() - 1);

   CGreenDayBearAdvanced *greenBearM1 = waveBearM1.GetGreenDay(waveBearM1.TotalGreenDays() - 1);
   CGreenDayBullAdvanced *greenBullM1 = waveBullM1.GetGreenDay(waveBullM1.TotalGreenDays() - 1);
   CArea *continueGreenBearM1 = (greenBearM1 != NULL) ? greenBearM1.GetContinue() : NULL;
   CArea *continueGreenBullM1 = (greenBullM1 != NULL) ? greenBullM1.GetContinue() : NULL;

   CMagentaBull* lastMagentaBullM1 = waveBullM1.GetArrayMagenta().At(waveBullM1.GetArrayMagenta().Total() - 1);
   CMagentaBear* lastMagentaBearM1 = waveBearM1.GetArrayMagenta().At(waveBearM1.GetArrayMagenta().Total() - 1);

   CArrayRed *arrayWaveBullH1 = ExtExpert.arrayWaveBullH1;
   CRedBull *waveBullH1 = arrayWaveBullH1.At(arrayWaveBullH1.Total() - 1);
   CArrayRed *arrayWaveBearH1 = ExtExpert.arrayWaveBearH1;
   CRedBear *waveBearH1 = arrayWaveBearH1.At(arrayWaveBearH1.Total() - 1);

   CArrayMABear *arrayBlueBearH1 = waveBearH1.GetArrayBlue();
   CMABear*blueBearH1 = arrayBlueBearH1.At(arrayBlueBearH1.Total() - 1);
   CArrayMABull *arrayBlueBullH1 = waveBullH1.GetArrayBlue();
   CMABull *blueBullH1 = arrayBlueBullH1.At(arrayBlueBullH1.Total() - 1);

   CGreenDayBearAdvanced *greenBearH1 = waveBearH1.GetGreenDay(waveBearH1.TotalGreenDays() - 1);
   CGreenDayBullAdvanced *greenBullH1 = waveBullH1.GetGreenDay(waveBullH1.TotalGreenDays() - 1);
   CArea *continueGreenBearH1 = (greenBearH1 != NULL) ? greenBearH1.GetContinue() : NULL;
   CArea *continueGreenBullH1 = (greenBullH1 != NULL) ? greenBullH1.GetContinue() : NULL;

   int waveBullLengthM1 = (waveBullM1 != NULL) ? waveBullM1.Length() : 0;
   int waveBearLengthM1 = (waveBearM1 != NULL) ? waveBearM1.Length() : 0;
   int blueBullLengthH1 = (blueBullH1 != NULL) ? blueBullH1.Length() : 0;
   int blueBearLengthH1= (blueBearH1 != NULL) ? blueBearH1.Length() : 0;
   int continueGreenBullLengthH1 = (continueGreenBullH1 != NULL) ? continueGreenBullH1.Length() : 0;
   int continueGreenBearLengthH1 = (continueGreenBearH1 != NULL) ? continueGreenBearH1.Length() : 0;
   int waveBullLengthH1 = (waveBullH1 != NULL) ? waveBullH1.Length() : 0;
   int waveBearLengthH1 = (waveBearH1 != NULL) ? waveBearH1.Length() : 0;

   bool continueGreenBullIntoH1 = (continueGreenBullH1 != NULL) ? continueGreenBullH1.Into() : false;
   bool continueGreenBearIntoH1 = (continueGreenBearH1 != NULL) ? continueGreenBearH1.Into() : false;
   bool blueBullIntoH1 = (blueBullH1 != NULL) ? blueBullH1.Into() : false;
   bool blueBearIntoH1 = (blueBearH1 != NULL) ? blueBearH1.Into() : false;
   bool waveBullIntoH1 = (waveBullH1 != NULL) ? waveBullH1.Into() : false;
   bool waveBearIntoH1 = (waveBearH1 != NULL) ? waveBearH1.Into() : false;

   double rsiA5gLongM1 = RSIAverageHighM1(5,waveBearM1.IndexLow());
   double rsiA10gLongM1 = RSIAverageHighM1(10,waveBearM1.IndexLow());
   double rsiA5gShortM1 = RSIAverageLowM1(5,waveBullM1.IndexHigh());
   double rsiA10gShortM1 = RSIAverageLowM1(10,waveBullM1.IndexHigh());

   double rsiA5LongM1 = RSIAverageHighM1(5,2);
   double rsiA20LongM1 = RSIAverageHighM1(20,2);
   double rsiA5ShortM1 = RSIAverageLowM1(5,2);
   double rsiA20ShortM1 = RSIAverageLowM1(20,2);

   double rsiWaveBullM1 = RSIBullWithSearchFirstBarM1(waveBullLengthM1 - waveBullM1.IndexHigh() + 1,waveBullM1.IndexHigh());
   double rsiWaveBearM1 = RSIBearWithSearchFirstBarM1(waveBearLengthM1 - waveBearM1.IndexLow() + 1,waveBearM1.IndexLow());

   double rsiBullShortM1 = RSILowM1(100,waveBullM1.IndexHigh());
   double rsiBearLongM1 = RSIHighM1(100,waveBearM1.IndexLow());

   int indexPosition = iBarShift(_Symbol,PERIOD_M1,position.Time());

   bool touchMALongM1 = false;
   bool touchMAShortM1 = false;
   for(int i = 1; i < indexPosition; i++)
   {
      if(Bar_M1(i).High() > bb_120M1.Middle(i) - PointATR(30))
         touchMALongM1 = true;
      if(Bar_M1(i).Low() < bb_120M1.Middle(i) + PointATR(30))
         touchMAShortM1 = true;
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

   //0-1
   Create(0,true);
   GetLastTest1()._leftLong = waveBullLengthH1;
   GetLastTest1()._leftShort = waveBearLengthH1;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 100;
   GetLastTest1()._finish = 2000;

   //2
   Create(0,true);
   GetLastTest1()._leftLong = blueBearLengthH1;
   GetLastTest1()._leftShort = blueBullLengthH1;
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 10;
   GetLastTest1()._finish = 200;

   //2
   Create(0,true);
   GetLastTest1()._leftLong = continueGreenBullLengthH1;
   GetLastTest1()._leftShort = continueGreenBearLengthH1;
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 50;
   GetLastTest1()._finish = 500;

   //2
   Create(0,true);
   GetLastTest1()._leftLong = continueGreenBearLengthH1;
   GetLastTest1()._leftShort = continueGreenBullLengthH1;
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 50;
   GetLastTest1()._finish = 500;

   //1
   Create();
   GetLastTest1()._leftLong = BB_120H1.Upper(indexPosition) - BB_120H1.Lower(indexPosition);
   GetLastTest1()._leftShort = BB_120H1.Upper(indexPosition) - BB_120H1.Lower(indexPosition);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 800;
   GetLastTest1()._finish = 3500;

   //6
   Create(2,true);
   GetLastTest1()._leftLong = BB_120H1.Lower(indexPosition) - iLow(_Symbol,PERIOD_M1,waveBearM1.IndexLow());
   GetLastTest1()._leftShort = iHigh(_Symbol,PERIOD_M1,waveBullM1.IndexHigh()) - BB_120H1.Upper(indexPosition);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 1000;
  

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
   GetLastTest1()._leftLong = BB_120H1.Middle(indexPosition) - iLow(_Symbol,PERIOD_M1,waveBearM1.IndexLow());
   GetLastTest1()._leftShort = iHigh(_Symbol,PERIOD_M1,waveBullM1.IndexHigh()) - BB_120H1.Middle(indexPosition);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 2000;

////////////BBH1+
////////////bb_120

   //21
   Create();
   GetLastTest1()._leftLong = bb_120M1.Upper(indexPosition) - bb_120M1.Lower(indexPosition);
   GetLastTest1()._leftShort = bb_120M1.Upper(indexPosition) - bb_120M1.Lower(indexPosition);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 300;
   GetLastTest1()._finish = 2000;

   //22
   Create(-1,true);
   GetLastTest1()._leftLong = MA_240M1.MA(indexPosition) - iLow(_Symbol,PERIOD_M1,waveBearM1.IndexLow());
   GetLastTest1()._leftShort = iHigh(_Symbol,PERIOD_M1,waveBullM1.IndexHigh()) - MA_240M1.MA(indexPosition);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 2000;

   //24
   Create();
   GetLastTest1()._leftLong = bb_120M1.Lower(5 + indexPosition) - bb_120M1.Lower(indexPosition);
   GetLastTest1()._leftShort = bb_120M1.Upper(indexPosition) - bb_120M1.Upper(5 + indexPosition);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 300;

   //25
   Create();
   GetLastTest1()._leftLong = bb_120M1.IndexTouchUpperBottom();
   GetLastTest1()._leftShort = bb_120M1.IndexTouchLowerTop();
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 10;
   GetLastTest1()._finish = 200;

////////////MA_240
//////////SAW + ATR + KK

   //26
   Create(3);
   GetLastTest1()._leftLong = SawM1(100,indexPosition);
   GetLastTest1()._leftShort = SawM1(100,indexPosition);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 5;
   GetLastTest1()._finish = 8;

   //27
   Create(3);
   GetLastTest1()._leftLong = SawM1(200,indexPosition);
   GetLastTest1()._leftShort = SawM1(200,indexPosition);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 7;
   GetLastTest1()._finish = 12;

   //28
   Create(4);
   GetLastTest1()._leftLong = SawM1(500,indexPosition);
   GetLastTest1()._leftShort = SawM1(500,indexPosition);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 10;
   GetLastTest1()._finish = 20;

   //29
   Create(4);
   GetLastTest1()._leftLong = SawM1(1000,indexPosition);
   GetLastTest1()._leftShort = SawM1(1000,indexPosition);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 15;
   GetLastTest1()._finish = 30;

   //26
   Create(3);
   GetLastTest1()._leftLong = SawM1(100,indexPosition);
   GetLastTest1()._leftShort = SawM1(100,indexPosition);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 2;
   GetLastTest1()._finish = 6;

   //27
   Create(3);
   GetLastTest1()._leftLong = SawM1(200,indexPosition);
   GetLastTest1()._leftShort = SawM1(200,indexPosition);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 3;
   GetLastTest1()._finish = 8;

   //28
   Create(4);
   GetLastTest1()._leftLong = SawM1(500,indexPosition);
   GetLastTest1()._leftShort = SawM1(500,indexPosition);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 4;
   GetLastTest1()._finish = 10;

   //29
   Create(4);
   GetLastTest1()._leftLong = SawM1(1000,indexPosition);
   GetLastTest1()._leftShort = SawM1(1000,indexPosition);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 5;
   GetLastTest1()._finish = 10;

   //31
   Create(5,true);
   GetLastTest1()._leftLong = KK(50,indexPosition,PERIOD_M1);
   GetLastTest1()._leftShort = KK(50,indexPosition,PERIOD_M1);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1.5;
   GetLastTest1()._finish = 2;

   //31
   Create(5,true);
   GetLastTest1()._leftLong = KK(50,indexPosition,PERIOD_M1);
   GetLastTest1()._leftShort = KK(50,indexPosition,PERIOD_M1);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 2;
   GetLastTest1()._finish = 2.8;

   //31
   Create(5,true);
   GetLastTest1()._leftLong = KK(100,indexPosition,PERIOD_M1);
   GetLastTest1()._leftShort = KK(100,indexPosition,PERIOD_M1);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1.5;
   GetLastTest1()._finish = 2;

   //31
   Create(5,true);
   GetLastTest1()._leftLong = KK(100,indexPosition,PERIOD_M1);
   GetLastTest1()._leftShort = KK(100,indexPosition,PERIOD_M1);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 2;
   GetLastTest1()._finish = 2.8;

   //31
   Create(5,true);
   GetLastTest1()._leftLong = KK(200,indexPosition,PERIOD_M1);
   GetLastTest1()._leftShort = KK(200,indexPosition,PERIOD_M1);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1.5;
   GetLastTest1()._finish = 2;

   //31
   Create(5,true);
   GetLastTest1()._leftLong = KK(200,indexPosition,PERIOD_M1);
   GetLastTest1()._leftShort = KK(200,indexPosition,PERIOD_M1);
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

   //28
   Create(-1,true);
   GetLastTest1()._leftLong = SawM1(waveBearM1.IndexLow(),1);
   GetLastTest1()._leftShort = SawM1(waveBullM1.IndexHigh(),1);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 2;
   GetLastTest1()._finish = 10;

   //59
   Create(-1,true);
   GetLastTest1()._leftLong = KK(indexPosition,1,PERIOD_M1);
   GetLastTest1()._leftShort = KK(indexPosition,1,PERIOD_M1);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 2;
   GetLastTest1()._finish = 3;

////////   /// SAW + ATR + KK
////////   /// RSI Bull Long

   //39
   Create(7);
   GetLastTest1()._leftLong = RSITouchBBHighM1(2);
   GetLastTest1()._leftShort = RSITouchBBLowM1(2);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1.5;
   GetLastTest1()._finish = 6;

   //39
   Create(7);
   GetLastTest1()._leftLong = RSITouchMA120HighM1(2);
   GetLastTest1()._leftShort = RSITouchMA120LowM1(2);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1.5;
   GetLastTest1()._finish = 6;

   //39
   Create(7);
   GetLastTest1()._leftLong = RSIHighM1(40,waveBearM1.IndexLow());
   GetLastTest1()._leftShort = RSILowM1(40,waveBullM1.IndexHigh());
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 2;
   GetLastTest1()._finish = 10;

   //39
   Create(7);
   GetLastTest1()._leftLong = RSIHighM1(20,waveBearM1.IndexLow());
   GetLastTest1()._leftShort = RSILowM1(20,waveBullM1.IndexHigh());
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 2;
   GetLastTest1()._finish = 10;

////////   /// RSI Bull Long
////////   /// RSI Bear Long

   //43
   Create(7);
   GetLastTest1()._leftLong = HowManyBearCandM1(30,indexPosition);
   GetLastTest1()._leftShort = HowManyBullCandM1(30,indexPosition);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 10;
   GetLastTest1()._finish = 30;

   //44
   Create(7);
   GetLastTest1()._leftLong = HowManyBearCandM1(50,indexPosition);
   GetLastTest1()._leftShort = HowManyBullCandM1(50,indexPosition);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 10;
   GetLastTest1()._finish = 40;

////////// Length

   //47
   Create(9,true);
   GetLastTest1()._leftLong = waveBearM1.TotalGreenDays();
   GetLastTest1()._leftShort = waveBullM1.TotalGreenDays();
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 10;

   //52
   Create(9,true);
   GetLastTest1()._leftLong = waveBearLengthM1;
   GetLastTest1()._leftShort = waveBullLengthM1;
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 50;
   GetLastTest1()._finish = 1000;

   //54
   Create(9,true);
   GetLastTest1()._leftLong = waveBearM1.Height();
   GetLastTest1()._leftShort = waveBullM1.Height();
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 400;
   GetLastTest1()._finish = 2000;

   //83
   Create(15,true);
   GetLastTest1()._leftLong = waveBearM1.IndexLow();
   GetLastTest1()._leftShort = waveBullM1.IndexHigh();
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 20;
   GetLastTest1()._finish = 100;

   //84
   Create(15,true);
   GetLastTest1()._leftLong = waveBearM1.IndexLow();
   GetLastTest1()._leftShort = waveBullM1.IndexHigh();
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 20;
   GetLastTest1()._finish = 100;

   //84
   Create(15,true);
   GetLastTest1()._leftLong = waveBearM1.IndexLow();
   GetLastTest1()._leftShort = waveBullM1.IndexHigh();
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 20;
   GetLastTest1()._finish = 100;

   //85
   Create(15,true);
   GetLastTest1()._leftLong = waveBearM1.IndexLow();
   GetLastTest1()._leftShort = waveBullM1.IndexHigh();
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 50;
   GetLastTest1()._finish = 100;

   //19
   Create(15,true);
   GetLastTest1()._leftLong = waveBearM1.IndexLow();
   GetLastTest1()._leftShort = waveBullM1.IndexHigh();
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 50;
   GetLastTest1()._finish = 150;

   //19
   Create(15,true);
   GetLastTest1()._leftLong = waveBearM1.IndexLow();
   GetLastTest1()._leftShort = waveBullM1.IndexHigh();
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 50;
   GetLastTest1()._finish = 150;

   //55
   Create(9);
   GetLastTest1()._leftLong = bb_120M1.Lower(waveBearLengthM1) - iLow(_Symbol,PERIOD_M1,waveBearM1.IndexLow());
   GetLastTest1()._leftShort = iHigh(_Symbol,PERIOD_M1,waveBullM1.IndexHigh()) - bb_120M1.Upper(waveBullLengthM1);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 400;
   GetLastTest1()._finish = 5000;



   //64
   Create(13);
   GetLastTest1()._leftLong = waveBearM1.NewZIndex();
   GetLastTest1()._leftShort = waveBullM1.NewZIndex();
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 10;

   //65
   Create(13,true);
   GetLastTest1()._leftLong = waveBearM1.ZIndex();
   GetLastTest1()._leftShort = waveBullM1.ZIndex();
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 10;

   //66
   Create(13,true);
   GetLastTest1()._leftLong = waveBearLengthM1;
   GetLastTest1()._leftShort = waveBullLengthM1;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 1000;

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


void CGreenM1BaseTP::CreateAndAdd_P2(CPositionInfo* position)
{

}
