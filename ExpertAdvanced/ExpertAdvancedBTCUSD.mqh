#include "..\Trend\HighVol\HeadTrendHighVol.mqh"

#include "ExpertAdvanced.mqh"

//#include "..\SubExperts\BB\BB\Symbols\BTCUSD\SubExpertBBBTCUSD.mqh"
#include "..\SubExperts\Break\Break\Symbols\BTCUSD\SubExpertBreakBTCUSD.mqh"
//#include "..\SubExperts\Green\Green\Symbols\BTCUSD\SubExpertGreenBTCUSD.mqh"
//#include "..\SubExperts\MA240\MA240\Symbols\BTCUSD\SubExpertMA240BTCUSD.mqh"
//#include "..\SubExperts\MA120\MA120\Symbols\BTCUSD\SubExpertMA120BTCUSD.mqh"

//#include "..\SubExperts\BB\BBM1\Symbols\BTCUSD\SubExpertBBM1BTCUSD.mqh"
//#include "..\SubExperts\Break\BreakM1\Symbols\BTCUSD\SubExpertBreakM1BTCUSD.mqh"
//#include "..\SubExperts\Green\GreenM1\Symbols\BTCUSD\SubExpertGreenM1BTCUSD.mqh"
//#include "..\SubExperts\MA240\MA240M1\Symbols\BTCUSD\SubExpertMA240M1BTCUSD.mqh"
//#include "..\SubExperts\MA120\MA120M1\Symbols\BTCUSD\SubExpertMA120M1BTCUSD.mqh"
//#include "..\SubExperts\Reversal\ReversalM1\Symbols\BTCUSD\SubExpertReversalM1BTCUSD.mqh"
//#include "..\SubExperts\BB\BBM5\Symbols\BTCUSD\SubExpertBBM5BTCUSD.mqh"
//#include "..\SubExperts\Green\GreenM5\Symbols\BTCUSD\SubExpertGreenM5BTCUSD.mqh"

//#include "..\SubExperts\Break\BreakM5\Symbols\BTCUSD\SubExpertBreakM5BTCUSD.mqh"
//#include "..\SubExperts\MA240\MA240M5\Symbols\BTCUSD\SubExpertMA240M5BTCUSD.mqh"
//#include "..\SubExperts\MA120\MA120M5\Symbols\BTCUSD\SubExpertMA120M5BTCUSD.mqh"

//#include "..\SubExperts\BB\BBM30\Symbols\BTCUSD\SubExpertBBM30BTCUSD.mqh"
//#include "..\SubExperts\Break\BreakM30\Symbols\BTCUSD\SubExpertBreakM30BTCUSD.mqh"
//#include "..\SubExperts\Green\GreenM30\Symbols\BTCUSD\SubExpertGreenM30BTCUSD.mqh"
//

//#include "..\SubExperts\BB\BBH1\Symbols\BTCUSD\SubExpertBBH1BTCUSD.mqh"
//#include "..\SubExperts\MA120\MA120H1\Symbols\BTCUSD\SubExpertMA120H1BTCUSD.mqh"
//#include "..\SubExperts\Green\GreenH1\Symbols\BTCUSD\SubExpertGreenH1BTCUSD.mqh"

//
//#include "..\SubExperts\BackSpecial\BackSpecial\Symbols\BTCUSD\SubExpertBackSpecialBTCUSD.mqh"
//#include "..\SubExperts\BackSpecial\BackSpecialM5\Symbols\BTCUSD\SubExpertBackSpecialM5BTCUSD.mqh"
//#include "..\SubExperts\Reversal\Reversal\Symbols\BTCUSD\SubExpertReversalBTCUSD.mqh"
//#include "..\SubExperts\Reversal\ReversalM5\Symbols\BTCUSD\SubExpertReversalM5BTCUSD.mqh"



class CExpertAdvancedBTCUSD : public CExpertAdvanced
{
   public: CExpertAdvancedBTCUSD();
   public: ~CExpertAdvancedBTCUSD(){};
   public: virtual void SetTrend();
};



CExpertAdvancedBTCUSD::CExpertAdvancedBTCUSD():
CExpertAdvanced()
{
//   _arraySubExpert.Add(new CSubExpertBBBTCUSD());
   _arraySubExpert.Add(new CSubExpertBreakBTCUSD());
//   _arraySubExpert.Add(new CSubExpertGreenBTCUSD());
//   _arraySubExpert.Add(new CSubExpertMA240BTCUSD());
   //_arraySubExpert.Add(new CSubExpertMA120BTCUSD());

//   _arraySubExpert.Add(new CSubExpertBBM1BTCUSD());
//   _arraySubExpert.Add(new CSubExpertBreakM1BTCUSD());
//   _arraySubExpert.Add(new CSubExpertGreenM1BTCUSD());
//   _arraySubExpert.Add(new CSubExpertMA120M1BTCUSD());
//   _arraySubExpert.Add(new CSubExpertReversalM1BTCUSD());

//   _arraySubExpert.Add(new CSubExpertBBM5BTCUSD());
 // _arraySubExpert.Add(new CSubExpertBreakM5BTCUSD());
//   _arraySubExpert.Add(new CSubExpertMA240M5BTCUSD());
//   _arraySubExpert.Add(new CSubExpertMA120M5BTCUSD());
//   _arraySubExpert.Add(new CSubExpertGreenM5BTCUSD());
//   _arraySubExpert.Add(new CSubExpertBBM30BTCUSD());
//   _arraySubExpert.Add(new CSubExpertBreakM30BTCUSD());

//   _arraySubExpert.Add(new CSubExpertBBH1BTCUSD());
//   _arraySubExpert.Add(new CSubExpertMA120H1BTCUSD());
   //_arraySubExpert.Add(new CSubExpertGreenH1BTCUSD());

//
//   _arraySubExpert.Add(new CSubExpertBackSpecialBTCUSD());
   //_arraySubExpert.Add(new CSubExpertBackSpecialM5BTCUSD());
//   _arraySubExpert.Add(new CSubExpertReversalBTCUSD());
//   _arraySubExpert.Add(new CSubExpertReversalM5BTCUSD());



   _countNumberNormal = 1;
}


void CExpertAdvancedBTCUSD::SetTrend()
{
   arrayGreenDayBear = new CArrayGreenDayBear(m_BB,&_ATR,4,4,60,clrGreen,"GreenDay",InpIsDrawWaveM15,2);
   arrayGreenDayBull = new CArrayGreenDayBull(m_BB,&_ATR,4,4,60,clrGreen,"GreenDay",InpIsDrawWaveM15,2);
   arrayWaveBull = new CArrayRedBull_M15_120_HighVol(arrayGreenDayBull,arrayGreenDayBear,m_MA_240_15);
   arrayWaveBear = new CArrayRedBear_M15_120_HighVol(arrayGreenDayBear,arrayGreenDayBull,m_MA_240_15);

   arrayGreenDayBearH1 = new CArrayGreenDayBear(m_BB_480_M15,GetPointer(_ATR),12,12,120,clrGreen,"GreenDayH1",InpIsDrawWaveH1,3);
   arrayGreenDayBullH1 = new CArrayGreenDayBull(m_BB_480_M15,GetPointer(_ATR),12,12,120,clrGreen,"GreenDayH1",InpIsDrawWaveH1,3);
   arrayWaveBearH1 = new CArrayRedBear_M15_480_HighVol(arrayGreenDayBearH1,arrayGreenDayBullH1,m_MA_960_15);
   arrayWaveBullH1 = new CArrayRedBull_M15_480_HighVol(arrayGreenDayBullH1,arrayGreenDayBearH1,m_MA_960_15);

   arrayGreenDayBearM5 = new CArrayGreenDayBear(GetBB_120_M5(),&_ATR,4,4,30,clrGreen,"GreenDay",InpIsDrawWaveM5,2);
   arrayGreenDayBullM5 = new CArrayGreenDayBull(GetBB_120_M5(),&_ATR,4,4,30,clrGreen,"GreenDay",InpIsDrawWaveM5,2);

   arrayWaveBullM5 = new CArrayRedBull_M5_120_HighVol(arrayGreenDayBullM5,arrayGreenDayBearM5,GetMA_240_M5());
   arrayWaveBearM5 = new CArrayRedBear_M5_120_HighVol(arrayGreenDayBearM5,arrayGreenDayBullM5,GetMA_240_M5());

   arrayGreenDayBearM1 = new CArrayGreenDayBear(GetBB_120_M1(),&_ATR,4,4,30,clrGreen,"GreenDayM1",false,2);
   arrayGreenDayBullM1 = new CArrayGreenDayBull(GetBB_120_M1(),&_ATR,4,4,30,clrGreen,"GreenDayM1",false,2);
   arrayWaveBullM1 = new CArrayRedBull_M1_120_HighVol(arrayGreenDayBullM1,arrayGreenDayBearM1,GetMA_240_M1());
   arrayWaveBearM1 = new CArrayRedBear_M1_120_HighVol(arrayGreenDayBearM1,arrayGreenDayBullM1,GetMA_240_M1());

   arrayGreenDayBearM30 = new CArrayGreenDayBear(GetBB_480_M30(),&_ATR,8,8,60,clrGreen,"GreenDayM30",false,2);
   arrayGreenDayBullM30 = new CArrayGreenDayBull(GetBB_480_M30(),&_ATR,8,8,60,clrGreen,"GreenDayM30",false,2);
   arrayWaveBullM30 = new CArrayRedBull_M30_120_HighVol(arrayGreenDayBullM30,arrayGreenDayBearM30,GetMA_480_M15());
   arrayWaveBearM30 = new CArrayRedBear_M30_120_HighVol(arrayGreenDayBearM30,arrayGreenDayBullM30,GetMA_480_M15());

   GraphicsSettingsStruct gssOrange;
   gssOrange._isDraw = false;
   gssOrange._widthDraw = 3;
   gssOrange._objname = "Orange";
   gssOrange._colorDraw = clrDarkOrange;
   arrayOrangeBull = new CArrayOrangeBull_M15_120_HighVol(gssOrange, m_BB, m_BB_480_M15);
   arrayOrangeBear = new CArrayOrangeBear_M15_120_HighVol(gssOrange, m_BB, m_BB_480_M15);

   gssOrange._isDraw = false;
   gssOrange._widthDraw = 3;
   gssOrange._objname = "OrangeM5";
   gssOrange._colorDraw = clrDarkOrange;
   arrayOrangeBullM5 = new CArrayOrangeBull_M5_120_HighVol(gssOrange, GetBB_120_M5(), GetBB_360_M5());
   arrayOrangeBearM5 = new CArrayOrangeBear_M5_120_HighVol(gssOrange, GetBB_120_M5(), GetBB_360_M5());

   gssOrange._isDraw = false;
   gssOrange._widthDraw = 3;
   gssOrange._objname = "OrangeM30";
   gssOrange._colorDraw = clrDarkOrange;
   arrayOrangeBullM30 = new CArrayOrangeBull_M30_120_HighVol(gssOrange, GetBB_120_M30(), GetBB_480_M30());
   arrayOrangeBearM30 = new CArrayOrangeBear_M30_120_HighVol(gssOrange, GetBB_120_M30(), GetBB_480_M30());

   gssOrange._isDraw = false;
   gssOrange._widthDraw = 3;
   gssOrange._objname = "OrangeM1";
   gssOrange._colorDraw = clrDarkOrange;
   arrayOrangeBullM1 = new CArrayOrangeBull_M1_120_HighVol(gssOrange, GetBB_120_M1(), GetBB_360_M1());
   arrayOrangeBearM1 = new CArrayOrangeBear_M1_120_HighVol(gssOrange, GetBB_120_M1(), GetBB_360_M1());

   GraphicsSettingsStruct gssPurple;
   gssPurple._isDraw = InpIsDrawWaveM15;
   gssPurple._widthDraw = 2;
   gssPurple._objname = "Purple";
   gssPurple._colorDraw = clrPurple;
   _arrayPurpleBear = new CArrayPurpleBear_M15_120_HighVol(gssPurple,m_BB);
   _arrayPurpleBull = new CArrayPurpleBull_M15_120_HighVol(gssPurple,m_BB);

   gssPurple._isDraw = InpIsDrawWaveM5;
   gssPurple._widthDraw = 2;
   gssPurple._objname = "PurpleM5";
   gssPurple._colorDraw = clrPurple;
   _arrayPurpleBearM5 = new CArrayPurpleBear_M5_120_HighVol(gssPurple,GetBB_120_M5());
   _arrayPurpleBullM5 = new CArrayPurpleBull_M5_120_HighVol(gssPurple,GetBB_120_M5());

   gssPurple._isDraw = false;
   gssPurple._widthDraw = 2;
   gssPurple._objname = "PurpleM30";
   gssPurple._colorDraw = clrPurple;
   _arrayPurpleBearM30 = new CArrayPurpleBear_M30_120_HighVol(gssPurple,GetBB_120_M30());
   _arrayPurpleBullM30 = new CArrayPurpleBull_M30_120_HighVol(gssPurple,GetBB_120_M30());

   gssPurple._isDraw = false;
   gssPurple._widthDraw = 2;
   gssPurple._objname = "PurpleM1";
   gssPurple._colorDraw = clrPurple;
   _arrayPurpleBearM1 = new CArrayPurpleBear_M1_120_HighVol(gssPurple,GetBB_120_M1());
   _arrayPurpleBullM1 = new CArrayPurpleBull_M1_120_HighVol(gssPurple,GetBB_120_M1());
}
