class CBBAUDUSD_Config : public CConfig
{
   public: CBBAUDUSD_Config();
};


CBBAUDUSD_Config::CBBAUDUSD_Config()
{

//Settings from Disk:

//treshold1 = 0.95;
//
//treshold2 = 0.8;
//
//filters -8
//
//train 2011+

//MAIN SET :

   _saveParam.BarSize = -500;
   _saveParam.barsMA = 60;
   _saveParam.TPBB = 280; //takeBB 280 ???
   _saveParam.SLTouchBB = 0;// SLTOUCHBB 0
   _saveParam.SLTouch34 = 60;// SLTouchMA - 60???
   _saveParam.SLGreen = 160; //slGreen 160
   _saveParam.SL_filters = 180; //slbase 180
   _saveParam.TP_filters = 0.23; //tpBase 2400 ???????????????
   _saveParam.timeTradeFinish = 21; //time 21 1 18 ???
   _saveParam.timeTradeFinishFriday = 18;
   _saveParam.timeTradeStart = 1;

   _saveParam.BorderHighFromLevel_BB = 0.3;
   _saveParam.BorderLowFromLevel_BB = 0;
   _saveParam.SL_Border = 360;
   _saveParam.TP_trade = 1600;
   _saveParam.SL_trade = 180;

   //_saveParam.BarSize = -500;
   //_saveParam.barsMA = 60;
   //_saveParam.TPBB = 300;
   //_saveParam.SLTouchBB = 200;
   //_saveParam.SLTouch34 = 200;
   //_saveParam.SLGreen = 200;
   //_saveParam.SL_filters = 250;
   //_saveParam.TP_filters = 0.23;
   //_saveParam.timeTradeFinish = 23;
   //_saveParam.timeTradeFinishFriday = 23;
   //_saveParam.timeTradeStart = 0;
}
