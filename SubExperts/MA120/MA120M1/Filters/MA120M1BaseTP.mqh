class CMA120M1BaseTP:public COptObj_BaseFilter
{
   protected: void CreateAndAdd_P1(CPositionInfo* position);
   protected: void CreateAndAdd_P2(CPositionInfo* position){};

   protected: void CreateAndAdd_P1(){};
   protected: void CreateAndAdd_P2(){};
   protected: virtual void SetLevelLong();
   protected: virtual void SetLevelShort();

   protected : virtual bool Trade();
};


bool CMA120M1BaseTP::Trade()
{
   for(int i = 0; i < TotalFilter(); i++)
   {
      double weightFilter =+ At(i).GetLevelNumberForSAGON();
   }
   return true;
}


void CMA120M1BaseTP::SetLevelLong()
{
   for(int i = 0; i < 10; i++)
   {
      _levelLong.Add(ExtExpert.GetBB_120_M1().Middle(1) + PointATR(i * 100));
   }
}


void CMA120M1BaseTP::SetLevelShort()
{
   for(int i = 0; i < 10; i++)
   {
      _levelShort.Add(ExtExpert.GetBB_120_M1().Middle(1) - PointATR(i * 100));
   }
}


void CMA120M1BaseTP::CreateAndAdd_P1(CPositionInfo* position)
{
   int indexPosition = iBarShift(_Symbol,PERIOD_M1,position.Time());

   CCustomBB* BB_120_M1 = ExtExpert.GetBB_120_M1();
   CCustomMA *MA_240_M1 = ExtExpert.GetMA_240_M1();
   CCustomMA* MA_240 = ExtExpert.GetMA_240_M15();
   CCustomBB* bb_120 = ExtExpert.GetBB_120_M15();
   CCustomBB* BB_120H1 = ExtExpert.GetBB_480_M15();
   CCustomBB* BB_100D1 = ExtExpert.GetBB_100_D1();
   CCustomBB* BB_120H4 = ExtExpert.GetBB_120_H4();

   CArrayRed *arrayWaveBullM1 = ExtExpert.arrayWaveBullM1;
   CRedBull *waveBullM1 = arrayWaveBullM1.At(arrayWaveBullM1.Total() - 1);
   CArrayRed *arrayWaveBearM1 = ExtExpert.arrayWaveBearM1;
   CRedBear *waveBearM1 = arrayWaveBearM1.At(arrayWaveBearM1.Total() - 1);

   CArrayAquaBull *arrayAquaBullM1 = waveBullM1.GetArrayAqua();
   CAquaBull* aquaBullM1 = arrayAquaBullM1.At(arrayAquaBullM1.Total() - 1);
   CArrayAquaBear *arrayAquaBearM1 = waveBearM1.GetArrayAqua();
   CAquaBear* aquaBearM1 = arrayAquaBearM1.At(arrayAquaBearM1.Total() - 1);

   CArrayMABull *arrayBlueBullM1 = waveBullM1.GetArrayBlue();
   CMABull *blueBullM1 = arrayBlueBullM1.At(arrayBlueBullM1.Total() - 1);
   CArrayMABear *arrayBlueBearM1 = waveBearM1.GetArrayBlue();
   CMABear *blueBearM1 = arrayBlueBearM1.At(arrayBlueBearM1.Total() - 1);

   CArrayRed *arrayWaveH1BearM1 = ExtExpert.arrayWaveBearH1;
   CRedBear *waveH1BearM1 = arrayWaveH1BearM1.At(arrayWaveH1BearM1.Total() - 1);
   CArrayRed *arrayWaveH1BullM1 = ExtExpert.arrayWaveBullH1;
   CRedBull *waveH1BullM1 = arrayWaveH1BullM1.At(arrayWaveH1BullM1.Total() - 1);
 
   bool isSpecialBullM1 = false;
   bool isSpecialBearM1 = false;

   int numberBigWaveOpenBullM1 = waveBullM1.GetArrayMagenta().NumberWave(indexPosition);
   int numberBigWaveOpenBearM1 = waveBearM1.GetArrayMagenta().NumberWave(indexPosition);

   int countStopedGreenDayBullM1 = waveBullM1.CountStopedGreenDay(indexPosition);
   int countStopedGreenDayBearM1 = waveBearM1.CountStopedGreenDay(indexPosition);

   int waveBullLengthM1 = (waveBullM1 != NULL) ? waveBullM1.Length() : 0;
   int waveBearLengthM1 = (waveBearM1 != NULL) ? waveBearM1.Length() : 0;
   int blueBullLengthM1 = (blueBullM1 != NULL) ? blueBullM1.Length() : 0;
   int blueBearLengthM1 = (blueBearM1 != NULL) ? blueBearM1.Length() : 0;

   int waveBullLengthH1 = (waveH1BullM1 != NULL) ? waveH1BullM1.Length() : 0;
   int waveBearLengthH1 = (waveH1BearM1 != NULL) ? waveH1BearM1.Length() : 0;

   bool waveBullIntoH1 = (waveH1BullM1 != NULL) ? waveH1BullM1.Into() : false;
   bool waveBearIntoH1 = (waveH1BearM1 != NULL) ? waveH1BearM1.Into() : false;

   double rsiA10gShortM1 = RSIAverageLowM1(10,blueBearLengthM1);
   double rsiA10gLongM1 = RSIAverageHighM1(10,blueBullLengthM1);

   int numberBigWaveH1BullM1 = waveH1BullM1.GetArrayMagenta().NumberWave(1);
   int numberBigWaveH1BearM1 = waveH1BearM1.GetArrayMagenta().NumberWave(1);

   MqlDateTime datetimeNow;
   TimeToStruct(TimeCurrent(),datetimeNow);

   double h1BearM1 = 0;
   double h2BearM1 = 0;
   double h1BullM1 = 0;
   double h2BullM1 = 0;
   int countBarsAfterGreenBullM1 = 0;
   int countBarsAfterGreenBearM1 = 0;

   CGreenDayBullAdvanced *lastGreenDayBullM1 = NULL;
   CGreenDayBearAdvanced *lastGreenDayBearM1 = NULL;

   if(waveBullM1.TotalStopedGreenDays() > 0 && countStopedGreenDayBullM1 >= 1)
   {
      lastGreenDayBullM1 = waveBullM1.GetGreenDay(waveBullM1.TotalStopedGreenDays() - 1);
      isSpecialBullM1 = lastGreenDayBullM1.GetContinue().IsSpecial();
      h1BullM1 = (lastGreenDayBullM1.GetIsStart() && lastGreenDayBullM1.GetIsFinish()) ? lastGreenDayBullM1.H1() : 0;
      h2BullM1 = (lastGreenDayBullM1.GetIsStart() && lastGreenDayBullM1.GetIsFinish()) ? lastGreenDayBullM1.H2() : 0;
      countBarsAfterGreenBullM1 = Bars(_Symbol,PERIOD_M1,lastGreenDayBullM1.dtStopGreenDay,TimeCurrent());
   }

   if(waveBearM1.TotalStopedGreenDays() > 0 && countStopedGreenDayBearM1 >= 1)
   {
      lastGreenDayBearM1 = waveBearM1.GetGreenDay(waveBearM1.TotalStopedGreenDays() - 1);
      isSpecialBearM1 = lastGreenDayBearM1.GetContinue().IsSpecial();
      h1BearM1 = (lastGreenDayBearM1.GetIsStart() && lastGreenDayBearM1.GetIsFinish()) ? lastGreenDayBearM1.H1() : 0;
      h2BearM1 = (lastGreenDayBearM1.GetIsStart() && lastGreenDayBearM1.GetIsFinish()) ? lastGreenDayBearM1.H2() : 0;
      countBarsAfterGreenBearM1 = Bars(_Symbol,PERIOD_M1,lastGreenDayBearM1.dtStopGreenDay,TimeCurrent());
   }

   double totalBlueSpecialBearM1 = 0;
   double totalBlueSpecialBullM1 = 0;
   for(int i = 0; i <= arrayBlueBearM1.Total() - 1;i++)
   {
      if(arrayBlueBearM1.At(i).IsSpecial())
         totalBlueSpecialBearM1 = totalBlueSpecialBearM1 + 1;
   }
   for(int i = 0; i <= arrayBlueBullM1.Total() - 1;i++)
   {
      if(arrayBlueBullM1.At(i).IsSpecial())
         totalBlueSpecialBullM1 = totalBlueSpecialBullM1 + 1;
   }

   double totalAquaSpecialBearM1 = 0;
   double totalAquaSpecialBullM1 = 0;
   for(int i = 0; i <= arrayAquaBearM1.Total() - 1;i++)
   {
      if(arrayAquaBearM1.At(i).IsSpecial())
         totalAquaSpecialBearM1 = totalAquaSpecialBearM1 + 1;
   }
   for(int i = 0; i <= arrayAquaBullM1.Total() - 1;i++)
   {
      if(arrayAquaBullM1.At(i).IsSpecial())
         totalAquaSpecialBullM1 = totalAquaSpecialBullM1 + 1;
   }

   double maxMAProfitShortM1 = 0;
   double maxMAProfitLongM1 = 0;
   for(int i = 1; i <= MathMin(indexPosition, 60); i++)
   {
      maxMAProfitLongM1 = MathMax(maxMAProfitLongM1, iHigh(_Symbol, PERIOD_M1,i) - MA_240_M1.MA(indexPosition));
      maxMAProfitShortM1 = MathMax(maxMAProfitShortM1, MA_240_M1.MA(indexPosition) - iLow(_Symbol, PERIOD_M1,i));
   }

   bool touchBBShort = false;
   bool touchBBLong = false;
   for(int i = 1; i < indexPosition; i++)
   {
      if(Bar_M1(i).High() > BB_120_M1.Upper(i) - PointATR(30))
         touchBBLong = true;

      if(Bar_M1(i).Low() < BB_120_M1.Lower(i) + PointATR(30))
         touchBBShort = true;
   }


   //0
   Create(0,true);
   GetLastTest1()._leftLong = waveBearLengthM1;
   GetLastTest1()._leftShort = waveBullLengthM1;
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 50;
   GetLastTest1()._finish = 1000;

   //1-2
   Create();
   GetLastTest1()._leftLong = BB_120_M1.Upper(indexPosition) - BB_120_M1.Lower(indexPosition);
   GetLastTest1()._leftShort = BB_120_M1.Upper(indexPosition) - BB_120_M1.Lower(indexPosition);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 800;
   GetLastTest1()._finish = 3500;
   RevertSign();

   //3
   Create(0);
   GetLastTest1()._leftLong = BB_120_M1.CountBarsOverMiddle(1000,indexPosition);
   GetLastTest1()._leftShort = BB_120_M1.CountBarsUnderMiddle(1000,indexPosition);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 5;
   GetLastTest1()._finish = 200;

   //4
   Create(0);
   GetLastTest1()._leftLong = BB_120_M1.CountBarsUnderMiddle(1000,indexPosition);
   GetLastTest1()._leftShort = BB_120_M1.CountBarsOverMiddle(1000,indexPosition);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 5;
   GetLastTest1()._finish = 200;

   //5
   Create(0);
   GetLastTest1()._leftLong = BB_120_M1.CountBarsOverMiddle(400,indexPosition);
   GetLastTest1()._leftShort = BB_120_M1.CountBarsUnderMiddle(400,indexPosition);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 5;
   GetLastTest1()._finish = 200;

   //6
   Create(0);
   GetLastTest1()._leftLong = BB_120_M1.CountBarsOverMA(1000,waveBullLengthM1);
   GetLastTest1()._leftShort = BB_120_M1.CountBarsUnderMA(1000,waveBearLengthM1);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 5;
   GetLastTest1()._finish = 200;

   //7
   Create(0);
   GetLastTest1()._leftLong = BB_120_M1.CountBarsOverMA(300,waveBullLengthM1);
   GetLastTest1()._leftShort = BB_120_M1.CountBarsUnderMA(300,waveBearLengthM1);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 5;
   GetLastTest1()._finish = 200;

   //8
   Create(-1,true);
   GetLastTest1()._leftLong = BB_120H1.Upper(indexPosition) - BB_120_M1.Middle(indexPosition);
   GetLastTest1()._leftShort = BB_120_M1.Middle(indexPosition) - BB_120H1.Lower(indexPosition);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 1000;

   //9
   Create(0,true);
   GetLastTest1()._leftLong = BB_120H1.Upper(indexPosition) - BB_120_M1.Middle(indexPosition);
   GetLastTest1()._leftShort = BB_120_M1.Middle(indexPosition) - BB_120H1.Lower(indexPosition);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 2000;

   //10
   Create(0);
   GetLastTest1()._leftLong = BB_120H1.CountBarsUnderLower(300,indexPosition);
   GetLastTest1()._leftShort = BB_120H1.CountBarsOverUpper(300,indexPosition);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 200;

   //11-12
   Create();
   GetLastTest1()._leftLong = BB_120_M1.Middle(indexPosition) - BB_100D1.Middle(indexPosition);
   GetLastTest1()._leftShort = BB_100D1.Middle(indexPosition) - BB_120_M1.Middle(indexPosition);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -6000;
   GetLastTest1()._finish = 6000;

   //13
   Create();
   GetLastTest1()._leftLong = BB_120H4.Middle(10) - BB_120H4.Middle(1);
   GetLastTest1()._leftShort = BB_120H4.Middle(1) - BB_120H4.Middle(10);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 100;

   //14-15
   Create(0);
   GetLastTest1()._leftLong = BB_120H1.Lower(10) - BB_120H1.Lower(1);
   GetLastTest1()._leftShort = BB_120H1.Upper(1) - BB_120H1.Upper(10);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -200;
   GetLastTest1()._finish = 200;

   //16-17
   Create(0);
   GetLastTest1()._leftLong = BB_120H1.Upper(1) - BB_120H1.Upper(10);
   GetLastTest1()._leftShort = BB_120H1.Lower(10) - BB_120H1.Lower(1);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -200;
   GetLastTest1()._finish = 200;

   //18-19
   Create(0);
   GetLastTest1()._leftLong = BB_120H1.Middle(10) - BB_120H1.Middle(1);
   GetLastTest1()._leftShort = BB_120H1.Middle(1) - BB_120H1.Middle(10);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -100;
   GetLastTest1()._finish = 100;

   //20
   Create(-1,true);
   GetLastTest1()._leftLong = BB_120_M1.Middle(indexPosition) - BB_120H1.Middle(indexPosition);
   GetLastTest1()._leftShort = BB_120H1.Middle(indexPosition) - BB_120_M1.Middle(indexPosition);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 2000;

   //21
   Create(1,true);
   GetLastTest1()._leftLong = BB_120H1.Upper(indexPosition) - BB_120_M1.Middle(indexPosition);
   GetLastTest1()._leftShort = BB_120_M1.Middle(indexPosition) - BB_120H1.Lower(indexPosition);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 300;
   GetLastTest1()._finish = 1200;
   GetLastFilter().AddLogicCondLong(BB_120H1.CountBarsOverUpper(900,indexPosition) <= 4);
   GetLastFilter().AddLogicCondShort(BB_120H1.CountBarsUnderLower(900,indexPosition) <= 4);

   //22
   Create(1,true);
   GetLastTest1()._leftLong = BB_120H1.Upper(indexPosition) - BB_120_M1.Middle(indexPosition);
   GetLastTest1()._leftShort = BB_120_M1.Middle(indexPosition) - BB_120H1.Lower(indexPosition);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 300;
   GetLastTest1()._finish = 1200;
   GetLastFilter().AddLogicCondLong(BB_120H1.CountBarsOverUpper(400,indexPosition) <= 4);
   GetLastFilter().AddLogicCondShort(BB_120H1.CountBarsUnderLower(400,indexPosition) <= 4);

   //23
   Create(1,true);
   GetLastTest1()._leftLong = BB_120H1.Upper(indexPosition) - BB_120_M1.Middle(indexPosition);
   GetLastTest1()._leftShort = BB_120_M1.Middle(indexPosition) - BB_120H1.Lower(indexPosition);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 300;
   GetLastTest1()._finish = 1200;
   GetLastFilter().AddLogicCondLong(BB_120H1.Upper(10) - BB_120H1.Upper(1) > PointATR(40));
   GetLastFilter().AddLogicCondShort(BB_120H1.Lower(1) - BB_120H1.Lower(10) > PointATR(40));

   //24
   Create(1,true);
   GetLastTest1()._leftLong = BB_120H1.Upper(indexPosition) - BB_120_M1.Middle(indexPosition);
   GetLastTest1()._leftShort = BB_120_M1.Middle(indexPosition) - BB_120H1.Lower(indexPosition);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 300;
   GetLastTest1()._finish = 1200;
   GetLastFilter().AddLogicCondLong(waveBearIntoH1 && numberBigWaveH1BearM1 == 1);
   GetLastFilter().AddLogicCondShort(waveBullIntoH1 && numberBigWaveH1BullM1 == 1);

   //25
   Create(1,true);
   GetLastTest1()._leftLong = BB_120H1.Upper(indexPosition) - BB_120_M1.Middle(indexPosition);
   GetLastTest1()._leftShort = BB_120_M1.Middle(indexPosition) - BB_120H1.Lower(indexPosition);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 300;
   GetLastTest1()._finish = 1200;
   GetLastFilter().AddLogicCondLong(waveBearIntoH1 && numberBigWaveH1BearM1 >= 2);
   GetLastFilter().AddLogicCondShort(waveBullIntoH1 && numberBigWaveH1BullM1 >= 2);

   //26
   Create(1,true);
   GetLastTest1()._leftLong = BB_120H1.Middle(indexPosition) - BB_120_M1.Middle(indexPosition);
   GetLastTest1()._leftShort = BB_120_M1.Middle(indexPosition) - BB_120H1.Middle(indexPosition);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 100;
   GetLastTest1()._finish = 1000;
   GetLastFilter().AddLogicCondLong(BB_120H1.CountBarsOverMiddle(300,indexPosition) <= 5);
   GetLastFilter().AddLogicCondShort(BB_120H1.CountBarsUnderMiddle(300,indexPosition) <= 5);

   //27
   Create(1,true);
   GetLastTest1()._leftLong = BB_120H1.Middle(indexPosition)- BB_120_M1.Middle(indexPosition);
   GetLastTest1()._leftShort = BB_120_M1.Middle(indexPosition) - BB_120H1.Middle(indexPosition);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 100;
   GetLastTest1()._finish = 1000;

////////////BBH1+
////////////bb_120

   //28
   Create(2);
   GetLastTest1()._leftLong = BB_120_M1.Upper(indexPosition) - BB_120_M1.Lower(indexPosition);
   GetLastTest1()._leftShort = BB_120_M1.Upper(indexPosition) - BB_120_M1.Lower(indexPosition);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 700;
   GetLastTest1()._finish = 2000;

   //29-30
   Create();
   GetLastTest1()._leftLong = BB_120_M1.Middle(10 + indexPosition) - BB_120_M1.Middle(indexPosition);
   GetLastTest1()._leftShort = BB_120_M1.Middle(indexPosition) - BB_120_M1.Middle(10 + indexPosition);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -100;
   GetLastTest1()._finish = 100;
   RevertSign();

//////////MA_240_M1
//////////SAW + ATR + KK

   //26
   Create(3);
   GetLastTest1()._leftLong = Saw(100,blueBullLengthM1);
   GetLastTest1()._leftShort = Saw(100,blueBearLengthM1);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 5;
   GetLastTest1()._finish = 8;

   //27
   Create(3);
   GetLastTest1()._leftLong = Saw(200,blueBullLengthM1);
   GetLastTest1()._leftShort = Saw(200,blueBearLengthM1);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 7;
   GetLastTest1()._finish = 12;

   //28
   Create(4);
   GetLastTest1()._leftLong = Saw(500,blueBullLengthM1);
   GetLastTest1()._leftShort = Saw(500,blueBearLengthM1);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 10;
   GetLastTest1()._finish = 20;

   //29
   Create(4);
   GetLastTest1()._leftLong = Saw(1000,blueBullLengthM1);
   GetLastTest1()._leftShort = Saw(1000,blueBearLengthM1);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 15;
   GetLastTest1()._finish = 30;

   //26
   Create(3);
   GetLastTest1()._leftLong = Saw(100,blueBullLengthM1);
   GetLastTest1()._leftShort = Saw(100,blueBearLengthM1);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 2;
   GetLastTest1()._finish = 6;

   //27
   Create(3);
   GetLastTest1()._leftLong = Saw(200,blueBullLengthM1);
   GetLastTest1()._leftShort = Saw(200,blueBearLengthM1);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 3;
   GetLastTest1()._finish = 8;

   //28
   Create(4);
   GetLastTest1()._leftLong = Saw(500,blueBullLengthM1);
   GetLastTest1()._leftShort = Saw(500,blueBearLengthM1);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 4;
   GetLastTest1()._finish = 10;

   //29
   Create(4);
   GetLastTest1()._leftLong = Saw(1000,blueBullLengthM1);
   GetLastTest1()._leftShort = Saw(1000,blueBearLengthM1);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 5;
   GetLastTest1()._finish = 10;

   //31
   Create(5);
   GetLastTest1()._leftLong = KK(50,blueBullLengthM1,PERIOD_M1);
   GetLastTest1()._leftShort = KK(50,blueBearLengthM1,PERIOD_M1);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1.5;
   GetLastTest1()._finish = 2;

   //31
   Create(5,true);
   GetLastTest1()._leftLong = KK(50,blueBullLengthM1,PERIOD_M1);
   GetLastTest1()._leftShort = KK(50,blueBearLengthM1,PERIOD_M1);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 2;
   GetLastTest1()._finish = 2.8;

   //31
   Create(5);
   GetLastTest1()._leftLong = KK(100,blueBullLengthM1,PERIOD_M1);
   GetLastTest1()._leftShort = KK(100,blueBearLengthM1,PERIOD_M1);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1.5;
   GetLastTest1()._finish = 2;

   //31
   Create(5,true);
   GetLastTest1()._leftLong = KK(100,blueBullLengthM1,PERIOD_M1);
   GetLastTest1()._leftShort = KK(100,blueBearLengthM1,PERIOD_M1);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 2;
   GetLastTest1()._finish = 2.8;

   //31
   Create(5);
   GetLastTest1()._leftLong = KK(200,blueBullLengthM1,PERIOD_M1);
   GetLastTest1()._leftShort = KK(200,blueBearLengthM1,PERIOD_M1);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1.5;
   GetLastTest1()._finish = 2;

   //31
   Create(5,true);
   GetLastTest1()._leftLong = KK(200,blueBullLengthM1,PERIOD_M1);
   GetLastTest1()._leftShort = KK(200,blueBearLengthM1,PERIOD_M1);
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
   GetLastTest1()._leftLong = Saw(indexPosition,1);
   GetLastTest1()._leftShort = Saw(indexPosition,1);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 4;
   GetLastTest1()._finish = 10;
   GetLastFilter().AddLogicCondLong(indexPosition > 40);
   GetLastFilter().AddLogicCondShort(indexPosition > 40);

   //59
   Create(-1,true);
   GetLastTest1()._leftLong = KK(indexPosition,1,PERIOD_M1);
   GetLastTest1()._leftShort = KK(indexPosition,1,PERIOD_M1);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 2;
   GetLastTest1()._finish = 3;
   GetLastFilter().AddLogicCondLong(indexPosition > 40);
   GetLastFilter().AddLogicCondShort(indexPosition > 40);

////////   /// SAW + ATR + KK
////////   /// RSI BullM1 Long

   //49-50
   Create(7);
   GetLastTest1()._leftLong = RSITouchBBHighM1(blueBullLengthM1);
   GetLastTest1()._leftShort = RSITouchBBLowM1(blueBearLengthM1);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1.1;
   GetLastTest1()._finish = 4;
   RevertSign();

   //51-52
   Create(7);
   GetLastTest1()._leftLong = RSIBullWithSearchFirstBarM1(80,waveBullM1.IndexHigh());
   GetLastTest1()._leftShort = RSIBearWithSearchFirstBarM1(80,waveBearM1.IndexLow());
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1.1;
   GetLastTest1()._finish = 3;
   RevertSign();

   //53-54
   Create(7);
   GetLastTest1()._leftLong = RSIBearWithSearchFirstBarM1(waveBullM1.IndexHigh() - blueBullLengthM1 + 1,blueBullLengthM1);
   GetLastTest1()._leftShort = RSIBullWithSearchFirstBarM1(waveBearM1.IndexLow() - blueBearLengthM1 + 1,blueBearLengthM1);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1.1;
   GetLastTest1()._finish = 8;
   RevertSign();

////////   /// RSI BullM1 Long
////////   /// RSI BearM1 Long

   //56
   Create(7);
   GetLastTest1()._leftLong = HowManyBearCand(50,blueBullLengthM1);
   GetLastTest1()._leftShort = HowManyBullCand(50,blueBearLengthM1);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 10;
   GetLastTest1()._finish = 40;

   //58
   Create(8);
   GetLastTest1()._leftLong = rsiA10gLongM1;
   GetLastTest1()._leftShort = rsiA10gShortM1;
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 5;

////////// Length

   //59
   Create(9,true);
   GetLastTest1()._leftLong = arrayAquaBullM1.Total();
   GetLastTest1()._leftShort = arrayAquaBearM1.Total();
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 10;

   //60
   Create(9,true);
   GetLastTest1()._leftLong = totalAquaSpecialBullM1;
   GetLastTest1()._leftShort = totalAquaSpecialBearM1;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 10;

   //61
   Create(9,true);
   GetLastTest1()._leftLong = totalBlueSpecialBullM1;
   GetLastTest1()._leftShort = totalBlueSpecialBearM1;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 10;

   //62
   Create(9,true);
   GetLastTest1()._leftLong = arrayBlueBullM1.Total();
   GetLastTest1()._leftShort = arrayBlueBearM1.Total();
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 10;
   GetLastFilter().AddLogicCondLong(arrayAquaBullM1.Total() == 2);
   GetLastFilter().AddLogicCondShort(arrayAquaBearM1.Total() == 2);

   //63
   Create(9,true);
   GetLastTest1()._leftLong = arrayBlueBullM1.Total();
   GetLastTest1()._leftShort = arrayBlueBearM1.Total();
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 10;
   GetLastFilter().AddLogicCondLong(arrayAquaBullM1.Total() >= 3);
   GetLastFilter().AddLogicCondShort(arrayAquaBearM1.Total() >= 3);

   //64
   Create(-1,true);
   GetLastTest1()._leftLong = iHigh(_Symbol,PERIOD_M1,iHighest(_Symbol,PERIOD_M1,MODE_HIGH,indexPosition)) -  Bar_M1(1).Close();
   GetLastTest1()._leftShort = Bar_M1(1).Close() - iLow(_Symbol,PERIOD_M1,iLowest(_Symbol,PERIOD_M1,MODE_LOW,indexPosition));
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 10;
   GetLastTest1()._finish = 800;

   //65
   Create(10,true);
   GetLastTest1()._leftLong = waveBullLengthM1;
   GetLastTest1()._leftShort = waveBearLengthM1;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 200;
   GetLastTest1()._finish = 1000;

   //66
   Create(10,true);
   GetLastTest1()._leftLong = waveBullM1.Height();
   GetLastTest1()._leftShort = waveBearM1.Height();
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 1000;
   GetLastTest1()._finish = 5000;

   //67
   Create(14,true);
   GetLastTest1()._leftLong = blueBullLengthM1;
   GetLastTest1()._leftShort = blueBearLengthM1;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 50;
   GetLastTest1()._finish = 100;
   GetLastFilter().AddLogicCondLong(BB_120_M1.CountBarsOverMiddle(indexPosition,1) <= 1);
   GetLastFilter().AddLogicCondShort(BB_120_M1.CountBarsUnderMiddle(indexPosition,1) <= 1);

   //68
   Create(14,true);
   GetLastTest1()._leftLong = blueBullLengthM1;
   GetLastTest1()._leftShort = blueBearLengthM1;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 50;
   GetLastTest1()._finish = 100;
   GetLastFilter().AddLogicCondLong(BB_120_M1.CountBarsOverMiddle(indexPosition,1) <= 4);
   GetLastFilter().AddLogicCondShort(BB_120_M1.CountBarsUnderMiddle(indexPosition,1) <= 4);

   //19
   Create(14,true);
   GetLastTest1()._leftLong = indexPosition;
   GetLastTest1()._leftShort = indexPosition;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 50;
   GetLastTest1()._finish = 150;
   GetLastFilter().AddLogicCondLong(BB_120H1.CountBarsOverMiddle(indexPosition,1) == 0);
   GetLastFilter().AddLogicCondShort(BB_120H1.CountBarsUnderMiddle(indexPosition,1) == 0);

   //19
   Create(14,true);
   GetLastTest1()._leftLong = indexPosition;
   GetLastTest1()._leftShort = indexPosition;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 50;
   GetLastTest1()._finish = 150;
   GetLastFilter().AddLogicCondLong(BB_120H1.CountBarsOverUpper(indexPosition,1) == 0);
   GetLastFilter().AddLogicCondShort(BB_120H1.CountBarsUnderLower(indexPosition,1) == 0);

   //69
   Create(10,true);
   GetLastTest1()._leftLong = BB_120_M1.Middle(indexPosition) - iLow(_Symbol,PERIOD_D1,5);
   GetLastTest1()._leftShort = iHigh(_Symbol,PERIOD_D1,5) - BB_120_M1.Middle(indexPosition);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 1000;
   GetLastTest1()._finish = 5000;

   //70
   Create(10,true);
   GetLastTest1()._leftLong = BB_120_M1.Middle(indexPosition) - iLow(_Symbol,PERIOD_D1,3);
   GetLastTest1()._leftShort = iHigh(_Symbol,PERIOD_D1,3) - BB_120_M1.Middle(indexPosition);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 1000;
   GetLastTest1()._finish = 5000;

   //71
   Create(-1,true);
   GetLastTest1()._leftLong = iHigh(_Symbol,PERIOD_M1,waveBullM1.IndexHigh()) - BB_120_M1.Middle(indexPosition);
   GetLastTest1()._leftShort = BB_120_M1.Middle(indexPosition) - iLow(_Symbol,PERIOD_M1,waveBearM1.IndexLow());
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 600;
   GetLastTest1()._finish = 1500;

   //72
   Create(10,true);
   GetLastTest1()._leftLong = BB_120_M1.Middle(indexPosition) - BB_120_M1.Upper(waveBullLengthM1);
   GetLastTest1()._leftShort = BB_120_M1.Lower(waveBearLengthM1) - BB_120_M1.Middle(indexPosition);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 400;
   GetLastTest1()._finish = 3000;
   GetLastFilter().AddLogicCondLong(totalBlueSpecialBullM1 == 0);
   GetLastFilter().AddLogicCondShort(totalBlueSpecialBearM1 == 0);

   //73
   Create(10,true);
   GetLastTest1()._leftLong = BB_120_M1.Middle(indexPosition) - BB_120_M1.Upper(waveBullLengthM1);
   GetLastTest1()._leftShort = BB_120_M1.Lower(waveBearLengthM1) - BB_120_M1.Middle(indexPosition);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 1000;
   GetLastTest1()._finish = 4000;
   GetLastFilter().AddLogicCondLong(totalBlueSpecialBullM1 == 1);
   GetLastFilter().AddLogicCondShort(totalBlueSpecialBearM1 == 1);

   //74
   Create(10,true);
   GetLastTest1()._leftLong = BB_120_M1.Middle(indexPosition) - BB_120_M1.Upper(waveBullLengthM1);
   GetLastTest1()._leftShort = BB_120_M1.Lower(waveBearLengthM1) - BB_120_M1.Middle(indexPosition);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 1000;
   GetLastTest1()._finish = 4000;
   GetLastFilter().AddLogicCondLong(totalBlueSpecialBullM1 >= 2);
   GetLastFilter().AddLogicCondShort(totalBlueSpecialBearM1 >= 2);

   //80
   Create(11,true);
   GetLastTest1()._leftLong = waveBullM1.NewZIndex();
   GetLastTest1()._leftShort = waveBearM1.NewZIndex();
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 10;

   //81
   Create(11,true);
   GetLastTest1()._leftLong = waveBullM1.ZIndex();
   GetLastTest1()._leftShort = waveBearM1.ZIndex();
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 10;

   //82
   Create(11,true);
   GetLastTest1()._leftLong = waveBullLengthM1;
   GetLastTest1()._leftShort = waveBearLengthM1;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 1000;
   GetLastFilter().AddLogicCondLong(waveBullM1.NewZIndex() >= 3);
   GetLastFilter().AddLogicCondShort(waveBearM1.NewZIndex() >= 3);

   //83
   Create(12,true);
   GetLastTest1()._leftLong = indexPosition;
   GetLastTest1()._leftShort = indexPosition;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 200;

   //84
   Create(12,true);
   GetLastTest1()._leftLong = indexPosition;
   GetLastTest1()._leftShort = indexPosition;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 100;
   GetLastFilter().AddLogicCondLong(waveBullM1.NewZIndex() >= 3);
   GetLastFilter().AddLogicCondShort(waveBearM1.NewZIndex() >= 3);

   //85
   Create();
   GetLastTest1()._leftLong = h1BullM1;
   GetLastTest1()._leftShort = h1BearM1;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 400;
   GetLastTest1()._finish = 1200;
   GetLastFilter().AddLogicCondLong(countStopedGreenDayBullM1 == 1 && h2BullM1 > 0);
   GetLastFilter().AddLogicCondShort(countStopedGreenDayBearM1 == 1 && h2BearM1 > 0);

   //86
   Create();
   GetLastTest1()._leftLong = h1BullM1;
   GetLastTest1()._leftShort = h1BearM1;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 400;
   GetLastTest1()._finish = 1200;
   GetLastFilter().AddLogicCondLong(countStopedGreenDayBullM1 >= 2 && h2BullM1 > 0);
   GetLastFilter().AddLogicCondShort(countStopedGreenDayBearM1 >= 2 && h2BearM1 > 0);

   //87
   Create(12);
   GetLastTest1()._leftLong = indexPosition;
   GetLastTest1()._leftShort = indexPosition;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 200;
   GetLastFilter().AddLogicCondLong(h2BullM1 < 0.7 * h1BullM1 && countStopedGreenDayBullM1 == 1 && h2BullM1 > 0);
   GetLastFilter().AddLogicCondShort(h2BearM1 < 0.7 * h1BearM1 && countStopedGreenDayBearM1 == 1 && h2BearM1 > 0);

   //89
   Create(13);
   GetLastTest1()._leftLong = countStopedGreenDayBullM1;
   GetLastTest1()._leftShort = countStopedGreenDayBearM1;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 10;
   GetLastFilter().AddLogicCondLong(h2BullM1 > 0);
   GetLastFilter().AddLogicCondShort(h2BearM1 > 0);

   //91
   Create(12);
   GetLastTest1()._leftLong = indexPosition;
   GetLastTest1()._leftShort = indexPosition;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 200;
   GetLastFilter().AddLogicCondLong(h2BullM1 < 0.7 * h1BullM1 && countStopedGreenDayBullM1 == 1 && h2BullM1 > 0);
   GetLastFilter().AddLogicCondShort(h2BearM1 < 0.7 * h1BearM1 && countStopedGreenDayBearM1 == 1 && h2BearM1 > 0);

   //92
   Create(12);
   GetLastTest1()._leftLong = indexPosition;
   GetLastTest1()._leftShort = indexPosition;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 200;
   GetLastFilter().AddLogicCondLong(h2BullM1 > 0.7 * h1BullM1 && countStopedGreenDayBullM1 == 1 && h2BullM1 > 0);
   GetLastFilter().AddLogicCondShort(h2BearM1 > 0.7 * h1BearM1 && countStopedGreenDayBearM1 == 1 && h2BearM1 > 0);

   //95
   Create(12,true);
   GetLastTest1()._leftLong = indexPosition;
   GetLastTest1()._leftShort = indexPosition;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 200;
   GetLastFilter().AddLogicCondLong(h2BullM1 > 0 && countStopedGreenDayBullM1 >= 2);
   GetLastFilter().AddLogicCondShort(h2BearM1 > 0 && countStopedGreenDayBearM1 >= 2);

   //96
   Create(13);
   GetLastTest1()._leftLong = h2BullM1/(h1BullM1 + DBL_EPSILON);
   GetLastTest1()._leftShort = h2BearM1/(h1BearM1 + DBL_EPSILON);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 0.5;
   GetLastTest1()._finish = 1.7;
   GetLastFilter().AddLogicCondLong(h2BullM1 > 0 && countStopedGreenDayBullM1 == 1);
   GetLastFilter().AddLogicCondShort(h2BearM1 > 0 && countStopedGreenDayBearM1 == 1);

   //99
   Create(13,true);
   GetLastTest1()._leftLong = h2BullM1/(h1BullM1 + DBL_EPSILON);
   GetLastTest1()._leftShort = h2BearM1/(h1BearM1 + DBL_EPSILON);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 0.5;
   GetLastTest1()._finish = 1.7;
   GetLastFilter().AddLogicCondLong(h2BullM1 > 0 && countStopedGreenDayBullM1 >= 2);
   GetLastFilter().AddLogicCondShort(h2BearM1 > 0 && countStopedGreenDayBearM1 >= 2);

   //100
   Create();
   GetLastTest1()._leftLong = countBarsAfterGreenBullM1;
   GetLastTest1()._leftShort = countBarsAfterGreenBearM1;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 100;
   GetLastFilter().AddLogicCondLong(!isSpecialBullM1 && h1BullM1 > PointATR(300) && countStopedGreenDayBullM1 == 1 && h2BullM1 > 0);
   GetLastFilter().AddLogicCondShort(!isSpecialBearM1 && h1BearM1 > PointATR(300) && countStopedGreenDayBearM1 == 1 && h2BearM1 > 0);

   //101
   Create(-1,true);
   GetLastTest1()._leftLong = countBarsAfterGreenBullM1;
   GetLastTest1()._leftShort = countBarsAfterGreenBearM1;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 60;
   GetLastFilter().AddLogicCondLong(!isSpecialBullM1 && h1BullM1 > PointATR(300) && countStopedGreenDayBullM1 >= 2 && h2BullM1 > 0);
   GetLastFilter().AddLogicCondShort(!isSpecialBearM1 && h1BearM1 > PointATR(300) && countStopedGreenDayBearM1 >= 2 && h2BearM1 > 0);

   //102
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
   GetLastTest1()._finish = 120;
   GetLastFilter().AddLogicCondLong(datetimeNow.hour >= 20);
   GetLastFilter().AddLogicCondShort(datetimeNow.hour >= 20);

   //int total = Total();
   //int stop = 0;
}


//void CMA120M1BaseTP::CreateAndAdd_P2()
//{
//   int indexPosition = iBarShift(_Symbol,PERIOD_M1,_position.Time());
//
//   CCustomMA* MA_240 = ExtExpert.GetMA_240_M15();
//   CCustomBB* bb_120 = ExtExpert.GetBB_120_M15();
//   CCustomBB* BB_120H1 = ExtExpert.GetBB_480_M15();
//
//   CArrayRed *arrayWaveBullM1 = ExtExpert.arrayWaveBullM1;
//   CRedBullM1 *waveBullM1 = arrayWaveBullM1.At(arrayWaveBullM1.Total() - 1);
//
//   CArrayAquaBullM1 *arrayAquaBullM1 = waveBullM1.GetArrayAqua();
//   CAquaBull* aquaBullM1 = arrayAquaBullM1.At(arrayAquaBullM1.Total() - 1);
//
//   CArrayRed *arrayWaveBearM1 = ExtExpert.arrayWaveBearM1;
//   CRedBearM1 *waveBearM1 = arrayWaveBearM1.At(arrayWaveBearM1.Total() - 1);
//
//   CArrayAquaBearM1 *arrayAquaBearM1 = waveBearM1.GetArrayAqua();
//   CAquaBear* aquaBearM1 = arrayAquaBearM1.At(arrayAquaBearM1.Total() - 1);
//
//   CArrayMABullM1 *arrayBlueBullM1 = waveBullM1.GetArrayBlue();
//   CMABullM1 *blueBullM1 = arrayBlueBullM1.At(arrayBlueBullM1.Total() - 1);
//
//   CArrayMABearM1 *arrayBlueBearM1 = waveBearM1.GetArrayBlue();
//   CMABearM1 *blueBearM1 = arrayBlueBearM1.At(arrayBlueBearM1.Total() - 1);
//
//   double rsiOpentoNowBullM1 = RSIBull(indexPosition + 1,1);
//   double rsiOpentoNowBearM1 = RSIBear(indexPosition + 1,1);
//
//   double maxMAProfitLongM1 = 0;
//   double maxMAProfitShortM1 = 0;
//   for(int i = 1; i <= MathMin(indexPosition, 60); i++)
//   {
//      maxMAProfitLongM1 = MathMax(maxMAProfitLongM1, iHigh(_Symbol, PERIOD_M1,i) - MA_240.MA(indexPosition));
//      maxMAProfitShortM1 = MathMax(maxMAProfitShortM1, MA_240.MA(indexPosition) - iLow(_Symbol, PERIOD_M1,i));
//
//   }
//
//   int blueBullLengthM1 = (blueBullM1 != NULL) ? blueBullM1.Length() : 0;
//   int blueBearLengthM1 = (blueBearM1 != NULL) ? blueBearM1.Length() : 0;
//
//   //104
//   Create(14,true);
//   GetLastTest1()._leftLong = blueBullLength;
//   GetLastTest1()._leftShort = blueBearLength;
//   GetLastTest1()._sign = SIGN_MORE;
//   GetLastTest1()._right = FUN_VARIABLE;
//   GetLastTest1()._start = 20;
//   GetLastTest1()._finish = 100;
//
//   GetLastTest2()._leftLong = arrayBlueBullM1.Total();
//   GetLastTest2()._leftShort = arrayBlueBearM1.Total();
//   GetLastTest2()._sign = SIGN_MORE;
//   GetLastTest2()._right = FUN_VARIABLE;
//   GetLastTest2()._start = 0;
//   GetLastTest2()._finish = 9;
//   GetLastFilter().AddLogicCondLong(BB_120_M1.CountBarsOverUpper(indexPosition,1) <= 1);
//   GetLastFilter().AddLogicCondShort(BB_120_M1.CountBarsUnderLower(indexPosition,1) <= 1);
//
//   //105
//   Create(14,true);
//   GetLastTest1()._leftLong = indexPosition;
//   GetLastTest1()._leftShort = indexPosition;
//   GetLastTest1()._sign = SIGN_MORE;
//   GetLastTest1()._right = FUN_VARIABLE;
//   GetLastTest1()._start = 20;
//   GetLastTest1()._finish = 80;
//
//   GetLastTest2()._leftLong = maxMAProfitLongM1;
//   GetLastTest2()._leftShort = maxMAProfitShortM1;
//   GetLastTest2()._sign = SIGN_LESS;
//   GetLastTest2()._right = FUN_POINT_ATR;
//   GetLastTest2()._start = 100;
//   GetLastTest2()._finish = 600;
//
//   //107
//   Create(15,true);
//   GetLastTest1()._leftLong = indexPosition;
//   GetLastTest1()._leftShort = indexPosition;
//   GetLastTest1()._sign = SIGN_MORE;
//   GetLastTest1()._right = FUN_VARIABLE;
//   GetLastTest1()._start = 10;
//   GetLastTest1()._finish = 100;
//
//   GetLastTest2()._leftLong = rsiOpentoNowBullM1;
//   GetLastTest2()._leftShort = rsiOpentoNowBearM1;
//   GetLastTest2()._sign = SIGN_LESS;
//   GetLastTest2()._right = FUN_VARIABLE;
//   GetLastTest2()._start = 1.1;
//   GetLastTest2()._finish = 1.6;
//
//   //108
//   Create(15,true);
//   GetLastTest1()._leftLong = indexPosition;
//   GetLastTest1()._leftShort = indexPosition;
//   GetLastTest1()._sign = SIGN_MORE;
//   GetLastTest1()._right = FUN_VARIABLE;
//   GetLastTest1()._start = 10;
//   GetLastTest1()._finish = 60;
//
//   GetLastTest2()._leftLong = rsiOpentoNowBullM1;
//   GetLastTest2()._leftShort = rsiOpentoNowBearM1;
//   GetLastTest2()._sign = SIGN_LESS;
//   GetLastTest2()._right = FUN_VARIABLE;
//   GetLastTest2()._start = 1.1;
//   GetLastTest2()._finish = 1.6;
//   GetLastFilter().AddLogicCondLong(BB_120_M1.CountBarsOverUpper(blueBullLengthM1,1) <= 1);
//   GetLastFilter().AddLogicCondShort(BB_120_M1.CountBarsUnderLower(blueBearLengthM1,1) <= 1);
//
//   //109
//   Create(16,true);
//   GetLastTest1()._leftLong = indexPosition;
//   GetLastTest1()._leftShort = indexPosition;
//   GetLastTest1()._sign = SIGN_MORE;
//   GetLastTest1()._right = FUN_VARIABLE;
//   GetLastTest1()._start = 50;
//   GetLastTest1()._finish = 110;
//
//   GetLastTest2()._leftLong = BB_120H1.Upper(1) - BB_120_M1.Middle(blueBullLengthM1);
//   GetLastTest2()._leftShort = BB_120_M1.Middle(blueBearLengthM1) - BB_120H1.Lower(1);
//   GetLastTest2()._sign = SIGN_MORE;
//   GetLastTest2()._right = FUN_POINT_ATR;
//   GetLastTest2()._start = 400;
//   GetLastTest2()._finish = 1300;
//
//   //110
//   Create(16,true);
//   GetLastTest1()._leftLong = waveBullM1.NewZIndex();
//   GetLastTest1()._leftShort = waveBearM1.NewZIndex();
//   GetLastTest1()._sign = SIGN_MORE;
//   GetLastTest1()._right = FUN_VARIABLE;
//   GetLastTest1()._start = 0;
//   GetLastTest1()._finish = 9;
//
//   GetLastTest2()._leftLong = BB_120H1.Upper(blueBullLengthM1) - BB_120_M1.Middle(blueBullLengthM1);
//   GetLastTest2()._leftShort = BB_120_M1.Middle(blueBearLengthM1) - BB_120H1.Lower(blueBullLengthM1);
//   GetLastTest2()._sign = SIGN_MORE;
//   GetLastTest2()._right = FUN_POINT_ATR;
//   GetLastTest2()._start = 400;
//   GetLastTest2()._finish = 1300;
//
//   //111
//   Create(16,true);
//   GetLastTest1()._leftLong = arrayBlueBullM1.Total();
//   GetLastTest1()._leftShort = arrayBlueBearM1.Total();
//   GetLastTest1()._sign = SIGN_MORE;
//   GetLastTest1()._right = FUN_VARIABLE;
//   GetLastTest1()._start = 0;
//   GetLastTest1()._finish = 9;
//
//   GetLastTest2()._leftLong = BB_120H1.Upper(blueBullLengthM1) - BB_120_M1.Middle(blueBullLengthM1);
//   GetLastTest2()._leftShort = BB_120_M1.Middle(blueBearLengthM1) - BB_120H1.Lower(blueBullLengthM1);
//   GetLastTest2()._sign = SIGN_MORE;
//   GetLastTest2()._right = FUN_POINT_ATR;
//   GetLastTest2()._start = 400;
//   GetLastTest2()._finish = 1300;
//
//   //112
//   Create(-1,true);
//   GetLastTest1()._leftLong = arrayBlueBullM1.Total();
//   GetLastTest1()._leftShort = arrayBlueBearM1.Total();
//   GetLastTest1()._sign = SIGN_MORE;
//   GetLastTest1()._right = FUN_VARIABLE;
//   GetLastTest1()._start = 1;
//   GetLastTest1()._finish = 10;
//
//   GetLastTest2()._leftLong = waveBullM1.NewZIndex();
//   GetLastTest2()._leftShort = waveBearM1.NewZIndex();
//   GetLastTest2()._sign = SIGN_MORE;
//   GetLastTest2()._right = FUN_VARIABLE;
//   GetLastTest2()._start = 1;
//   GetLastTest2()._finish = 10;
//
//   //113
//   Create(2,true);
//   GetLastTest1()._leftLong = waveBullM1.ZIndex();
//   GetLastTest1()._leftShort = waveBearM1.ZIndex();
//   GetLastTest1()._sign = SIGN_MORE;
//   GetLastTest1()._right = FUN_VARIABLE;
//   GetLastTest1()._start = 0;
//   GetLastTest1()._finish = 9;
//
//   GetLastTest2()._leftLong = BB_120_M1.Delta(1);
//   GetLastTest2()._leftShort = BB_120_M1.Delta(1);
//   GetLastTest2()._sign = SIGN_MORE;
//   GetLastTest2()._right = FUN_POINT_ATR;
//   GetLastTest2()._start = 600;
//   GetLastTest2()._finish = 1500;
//
//   //114
//   Create(2,true);
//   GetLastTest1()._leftLong = waveBullM1.NewZIndex();
//   GetLastTest1()._leftShort = waveBearM1.NewZIndex();
//   GetLastTest1()._sign = SIGN_MORE;
//   GetLastTest1()._right = FUN_VARIABLE;
//   GetLastTest1()._start = 0;
//   GetLastTest1()._finish = 9;
//
//   GetLastTest2()._leftLong = BB_120_M1.Delta(1);
//   GetLastTest2()._leftShort = BB_120_M1.Delta(1);
//   GetLastTest2()._sign = SIGN_MORE;
//   GetLastTest2()._right = FUN_POINT_ATR;
//   GetLastTest2()._start = 600;
//   GetLastTest2()._finish = 1500;
//
//   //116
//   Create();
//   GetLastTest1()._leftLong = RSIBearWithSearchFirstBar(waveBullM1.IndexHighM1() - blueBullLengthM1 + 1,blueBullLengthM1);
//   GetLastTest1()._leftShort = RSIBullWithSearchFirstBar(waveBearM1.IndexLowM1() - blueBearLengthM1 + 1,blueBearLengthM1);
//   GetLastTest1()._sign = SIGN_MORE;
//   GetLastTest1()._right = FUN_VARIABLE;
//   GetLastTest1()._start = 1.6;
//   GetLastTest1()._finish = 2.5;
//
//   GetLastTest2()._leftLong = RSiLow(100,waveBullM1.IndexHighM1() + 1);
//   GetLastTest2()._leftShort = RSiHigh(100,waveBearM1.IndexLowM1() + 1);
//   GetLastTest2()._sign = SIGN_LESS;
//   GetLastTest2()._right = FUN_VARIABLE;
//   GetLastTest2()._start = 1.1;
//   GetLastTest2()._finish = 2;
//
//   //117
//   Create(2,true);
//   GetLastTest1()._leftLong = RSITouchBBHighM1(blueBullLengthM1);
//   GetLastTest1()._leftShort = RSITouchBBLowM1(blueBearLengthM1);
//   GetLastTest1()._sign = SIGN_MORE;
//   GetLastTest1()._right = FUN_VARIABLE;
//   GetLastTest1()._start = 1.6;
//   GetLastTest1()._finish = 6;
//
//   GetLastTest2()._leftLong = BB_120_M1.Delta(blueBullLengthM1);
//   GetLastTest2()._leftShort = BB_120_M1.Delta(blueBearLengthM1);
//   GetLastTest2()._sign = SIGN_MORE;
//   GetLastTest2()._right = FUN_POINT_ATR;
//   GetLastTest2()._start = 600;
//   GetLastTest2()._finish = 1500;
//
//   //int total = Total();
//   //int stop = 0;
//}
