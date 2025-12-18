//class CBarInfo
//{
//   protected: int _handle;
//   
//   public: double Open(const int index) const {double a[1];CopyBuffer(_handle,0,index,1,a);return(a[0]);};
//   public: double High(const int index) const {double a[1];CopyBuffer(_handle,1,index,1,a);return(a[0]);};
//   public: double Low(const int index) const {double a[1];CopyBuffer(_handle,2,index,1,a);return(a[0]);};
//   public: double Close(const int index) const {double a[1];CopyBuffer(_handle,3,index,1,a);return(a[0]);};
//   public: double ShadeHigh(const int index) const {double a[1];CopyBuffer(_handle,4,index,1,a);return(a[0]);};
//   public: double BodySize(const int index) const {double a[1];CopyBuffer(_handle,5,index,1,a);return(a[0]);};
//   public: double ShadeLow(const int index) const {double a[1];CopyBuffer(_handle,6,index,1,a);return(a[0]);};
//   public: double BodySizeHL(const int index) const {double a[1];CopyBuffer(_handle,7,index,1,a);return(a[0]);};
//
//   public: bool Create();
//
//   protected: string _symbol;
//   protected: ENUM_TIMEFRAMES _timeFrame;
//
//   public: CBarInfo(string symbol,ENUM_TIMEFRAMES timeFrame);
//};
//
//
//CBarInfo::CBarInfo(string symbol,ENUM_TIMEFRAMES timeFrame)
//{
//   _symbol = symbol;
//   _timeFrame = timeFrame;
//}
//
//
//bool CBarInfo::Create()
//{
//   MqlParam parameters[1];
//   parameters[0].type=TYPE_STRING;
//   parameters[0].string_value = "::Indicator\\Bar.ex5";
//
//   _handle = IndicatorCreate(_symbol,_timeFrame,IND_CUSTOM,1,parameters);
//
//   return(true);
//}
