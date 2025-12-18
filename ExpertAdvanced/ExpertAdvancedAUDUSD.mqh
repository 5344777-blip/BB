#include "..\Trend\MediumVol\HeadTrendMediumVol.mqh"

#include "ExpertAdvanced.mqh"

//#include "..\SubExperts\BB\BB\Symbols\AUDUSD\SubExpertBBAUDUSD.mqh"
//
//#include "..\SubExperts\Break\Break\Symbols\AUDUSD\SubExpertBreakAUDUSD.mqh"
//#include "..\SubExperts\Green\Green\Symbols\AUDUSD\SubExpertGreenAUDUSD.mqh"
//#include "..\SubExperts\MA240\MA240\Symbols\AUDUSD\SubExpertMA240AUDUSD.mqh"
//#include "..\SubExperts\MA120\MA120\Symbols\AUDUSD\SubExpertMA120AUDUSD.mqh"
//
//#include "..\SubExperts\BB\BBM1\Symbols\AUDUSD\SubExpertBBM1AUDUSD.mqh"
//#include "..\SubExperts\Break\BreakM1\Symbols\AUDUSD\SubExpertBreakM1AUDUSD.mqh"
//#include "..\SubExperts\Green\GreenM1\Symbols\AUDUSD\SubExpertGreenM1AUDUSD.mqh"
//#include "..\SubExperts\MA240\MA240M1\Symbols\AUDUSD\SubExpertMA240M1AUDUSD.mqh"
//#include "..\SubExperts\MA120\MA120M1\Symbols\AUDUSD\SubExpertMA120M1AUDUSD.mqh"
//#include "..\SubExperts\Reversal\ReversalM1\Symbols\AUDUSD\SubExpertReversalM1AUDUSD.mqh"
//
//#include "..\SubExperts\BB\BBM5\Symbols\AUDUSD\SubExpertBBM5AUDUSD.mqh"
//#include "..\SubExperts\Green\GreenM5\Symbols\AUDUSD\SubExpertGreenM5AUDUSD.mqh"
//#include "..\SubExperts\Break\BreakM5\Symbols\AUDUSD\SubExpertBreakM5AUDUSD.mqh"
//#include "..\SubExperts\MA240\MA240M5\Symbols\AUDUSD\SubExpertMA240M5AUDUSD.mqh"
//#include "..\SubExperts\MA120\MA120M5\Symbols\AUDUSD\SubExpertMA120M5AUDUSD.mqh"
//
//#include "..\SubExperts\BB\BBM30\Symbols\AUDUSD\SubExpertBBM30AUDUSD.mqh"
//#include "..\SubExperts\Break\BreakM30\Symbols\AUDUSD\SubExpertBreakM30AUDUSD.mqh"
//#include "..\SubExperts\Green\GreenM30\Symbols\AUDUSD\SubExpertGreenM30AUDUSD.mqh"
//
//#include "..\SubExperts\BB\BBH1\Symbols\AUDUSD\SubExpertBBH1AUDUSD.mqh"
//#include "..\SubExperts\MA120\MA120H1\Symbols\AUDUSD\SubExpertMA120H1AUDUSD.mqh"
//#include "..\SubExperts\Green\GreenH1\Symbols\AUDUSD\SubExpertGreenH1AUDUSD.mqh"
//
//#include "..\SubExperts\BackSpecial\BackSpecial\Symbols\AUDUSD\SubExpertBackSpecialAUDUSD.mqh"
//#include "..\SubExperts\BackSpecial\BackSpecialM5\Symbols\AUDUSD\SubExpertBackSpecialM5AUDUSD.mqh"
//#include "..\SubExperts\Reversal\Reversal\Symbols\AUDUSD\SubExpertReversalAUDUSD.mqh"
//#include "..\SubExperts\Reversal\ReversalM5\Symbols\AUDUSD\SubExpertReversalM5AUDUSD.mqh"


class CExpertAdvancedAUDUSD : public CExpertAdvanced
{
   public: CExpertAdvancedAUDUSD();
   public: ~CExpertAdvancedAUDUSD(){};
   public: virtual void SetTrend();
};


CExpertAdvancedAUDUSD::CExpertAdvancedAUDUSD():
CExpertAdvanced()
{
//   _arraySubExpert.Add(new CSubExpertBBAUDUSD());
//   _arraySubExpert.Add(new CSubExpertBreakAUDUSD());
//      _arraySubExpert.Add(new CSubExpertGreenAUDUSD());
//   _arraySubExpert.Add(new CSubExpertMA240AUDUSD());
//   _arraySubExpert.Add(new CSubExpertMA120AUDUSD());
//
//   _arraySubExpert.Add(new CSubExpertBBM1AUDUSD());
//   _arraySubExpert.Add(new CSubExpertBreakM1AUDUSD());
//   _arraySubExpert.Add(new CSubExpertGreenM1AUDUSD());
//   _arraySubExpert.Add(new CSubExpertMA120M1AUDUSD());
//   _arraySubExpert.Add(new CSubExpertReversalM1AUDUSD());
//
//   _arraySubExpert.Add(new CSubExpertBBM5AUDUSD());
//   _arraySubExpert.Add(new CSubExpertBreakM5AUDUSD());
//      _arraySubExpert.Add(new CSubExpertGreenM5AUDUSD());
//   _arraySubExpert.Add(new CSubExpertMA240M5AUDUSD());
//   _arraySubExpert.Add(new CSubExpertMA120M5AUDUSD());
//
//   _arraySubExpert.Add(new CSubExpertBBM30AUDUSD());
//   _arraySubExpert.Add(new CSubExpertBreakM30AUDUSD());
//
//   _arraySubExpert.Add(new CSubExpertBBH1AUDUSD());
//   _arraySubExpert.Add(new CSubExpertMA120H1AUDUSD());
//   _arraySubExpert.Add(new CSubExpertGreenH1AUDUSD());
//
//   _arraySubExpert.Add(new CSubExpertBackSpecialAUDUSD());
//   _arraySubExpert.Add(new CSubExpertBackSpecialM5AUDUSD());
//   _arraySubExpert.Add(new CSubExpertReversalAUDUSD());
//   _arraySubExpert.Add(new CSubExpertReversalM5AUDUSD());


   _countNumberNormal = 2;
}


void CExpertAdvancedAUDUSD::SetTrend()
{
   arrayGreenDayBear = new CArrayGreenDayBear(m_BB,&_ATR,4,4,50,clrGreen,"GreenDay",InpIsDrawWaveM15,2);
   arrayGreenDayBull = new CArrayGreenDayBull(m_BB,&_ATR,4,4,50,clrGreen,"GreenDay",InpIsDrawWaveM15,2);
   arrayWaveBull = new CArrayRedBull_M15_120_LowVol(arrayGreenDayBull,arrayGreenDayBear,m_MA_240_15);
   arrayWaveBear = new CArrayRedBear_M15_120_LowVol(arrayGreenDayBear,arrayGreenDayBull,m_MA_240_15);

   arrayGreenDayBearH1 = new CArrayGreenDayBear(m_BB_480_M15,GetPointer(_ATR),8,8,100,clrGreen,"GreenDayH1",InpIsDrawWaveH1,4);
   arrayGreenDayBullH1 = new CArrayGreenDayBull(m_BB_480_M15,GetPointer(_ATR),8,8,100,clrGreen,"GreenDayH1",InpIsDrawWaveH1,4);
   arrayWaveBearH1 = new CArrayRedBear_M15_480_LowVol(arrayGreenDayBearH1,arrayGreenDayBullH1,m_MA_960_15);
   arrayWaveBullH1 = new CArrayRedBull_M15_480_LowVol(arrayGreenDayBullH1,arrayGreenDayBearH1,m_MA_960_15);

   arrayGreenDayBearM5 = new CArrayGreenDayBear(GetBB_120_M5(),&_ATR,4,4,25,clrGreen,"GreenDay",InpIsDrawWaveM5,2);
   arrayGreenDayBullM5 = new CArrayGreenDayBull(GetBB_120_M5(),&_ATR,4,4,25,clrGreen,"GreenDay",InpIsDrawWaveM5,2);
   arrayWaveBullM5 = new CArrayRedBull_M5_120_LowVol(arrayGreenDayBullM5,arrayGreenDayBearM5,GetMA_240_M5());
   arrayWaveBearM5 = new CArrayRedBear_M5_120_LowVol(arrayGreenDayBearM5,arrayGreenDayBullM5,GetMA_240_M5());

   arrayGreenDayBearM1 = new CArrayGreenDayBear(GetBB_120_M1(),&_ATR,4,4,10,clrGreen,"GreenDayM1",InpIsDrawWaveM1,2);
   arrayGreenDayBullM1 = new CArrayGreenDayBull(GetBB_120_M1(),&_ATR,4,4,10,clrGreen,"GreenDayM1",InpIsDrawWaveM1,2);
   arrayWaveBullM1 = new CArrayRedBull_M1_120_LowVol(arrayGreenDayBullM1,arrayGreenDayBearM1,GetMA_240_M1());
   arrayWaveBearM1 = new CArrayRedBear_M1_120_LowVol(arrayGreenDayBearM1,arrayGreenDayBullM1,GetMA_240_M1());

   arrayGreenDayBearM30 = new CArrayGreenDayBear(GetBB_480_M30(),&_ATR,8,8,60,clrGreen,"GreenDayM30",InpIsDrawWaveM30,2);
   arrayGreenDayBullM30 = new CArrayGreenDayBull(GetBB_480_M30(),&_ATR,8,8,60,clrGreen,"GreenDayM30",InpIsDrawWaveM30,2);
   arrayWaveBullM30 = new CArrayRedBull_M30_120_LowVol(arrayGreenDayBullM30,arrayGreenDayBearM30,GetMA_480_M15());
   arrayWaveBearM30 = new CArrayRedBear_M30_120_LowVol(arrayGreenDayBearM30,arrayGreenDayBullM30,GetMA_480_M15());

   GraphicsSettingsStruct gssOrange;
   gssOrange._isDraw = InpIsDrawWaveM15;
   gssOrange._widthDraw = 3;
   gssOrange._objname = "Orange";
   gssOrange._colorDraw = clrDarkOrange;
   arrayOrangeBull = new CArrayOrangeBull_M15_120_MediumVol(gssOrange, m_BB, m_BB_480_M15);
   arrayOrangeBear = new CArrayOrangeBear_M15_120_MediumVol(gssOrange, m_BB, m_BB_480_M15); 

   gssOrange._isDraw = InpIsDrawWaveM5;
   gssOrange._widthDraw = 3;
   gssOrange._objname = "OrangeM5";
   gssOrange._colorDraw = clrDarkOrange;
   arrayOrangeBullM5 = new CArrayOrangeBull_M5_120_MediumVol(gssOrange, GetBB_120_M5(), GetBB_360_M5());
   arrayOrangeBearM5 = new CArrayOrangeBear_M5_120_MediumVol(gssOrange, GetBB_120_M5(), GetBB_360_M5());

   gssOrange._isDraw = InpIsDrawWaveM30;
   gssOrange._widthDraw = 3;
   gssOrange._objname = "OrangeM30";
   gssOrange._colorDraw = clrDarkOrange;
   arrayOrangeBullM30 = new CArrayOrangeBull_M30_120_MediumVol(gssOrange, GetBB_120_M30(), GetBB_480_M30());
   arrayOrangeBearM30 = new CArrayOrangeBear_M30_120_MediumVol(gssOrange, GetBB_120_M30(), GetBB_480_M30());

   gssOrange._isDraw = InpIsDrawWaveM1;
   gssOrange._widthDraw = 3;
   gssOrange._objname = "OrangeM1";
   gssOrange._colorDraw = clrDarkOrange;
   arrayOrangeBullM1 = new CArrayOrangeBull_M1_120_MediumVol(gssOrange, GetBB_120_M1(), GetBB_360_M1());
   arrayOrangeBearM1 = new CArrayOrangeBear_M1_120_MediumVol(gssOrange, GetBB_120_M1(), GetBB_360_M1());

   GraphicsSettingsStruct gssPurple;
   gssPurple._isDraw = InpIsDrawWaveM15;
   gssPurple._widthDraw = 2;
   gssPurple._objname = "Purple";
   gssPurple._colorDraw = clrPurple;
   _arrayPurpleBear = new CArrayPurpleBear_M15_120_MediumVol(gssPurple,m_BB);
   _arrayPurpleBull = new CArrayPurpleBull_M15_120_MediumVol(gssPurple,m_BB);

   gssPurple._isDraw = InpIsDrawWaveM5;
   gssPurple._widthDraw = 2;
   gssPurple._objname = "PurpleM5";
   gssPurple._colorDraw = clrPurple;
   _arrayPurpleBearM5 = new CArrayPurpleBear_M5_120_MediumVol(gssPurple,GetBB_120_M5());
   _arrayPurpleBullM5 = new CArrayPurpleBull_M5_120_MediumVol(gssPurple,GetBB_120_M5());

   gssPurple._isDraw = InpIsDrawWaveM30;
   gssPurple._widthDraw = 2;
   gssPurple._objname = "PurpleM30";
   gssPurple._colorDraw = clrPurple;
   _arrayPurpleBearM30 = new CArrayPurpleBear_M30_120_MediumVol(gssPurple,GetBB_120_M30());
   _arrayPurpleBullM30 = new CArrayPurpleBull_M30_120_MediumVol(gssPurple,GetBB_120_M30());

   gssPurple._isDraw = InpIsDrawWaveM1;
   gssPurple._widthDraw = 2;
   gssPurple._objname = "PurpleM1";
   gssPurple._colorDraw = clrPurple;
   _arrayPurpleBearM1 = new CArrayPurpleBear_M1_120_MediumVol(gssPurple,GetBB_120_M1());
   _arrayPurpleBullM1 = new CArrayPurpleBull_M1_120_MediumVol(gssPurple,GetBB_120_M1());
}
