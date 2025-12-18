enum ENUM_FUNCTION
{
   FUN_VARIABLE,
   FUN_POINT_ATR
};


enum ENUM_SIGN
{
   SIGN_MORE = 0,
   SIGN_LESS = 1,
   SIGN_INTERVAL = 2
};


class CTest:public CObject
{
   //CheckForTestingSAGON тоже самое что и артемовская функция, сделанно отдельно потому,
   //что не удобно отслеживать изменения.
   //по-хорошему тут нужно наследавание делать и класс CTest(а также CFilter) более
   //абстрактным, а не каждому свою функцию писать
   //(CheckForTestingSAGON,CheckForTestingArtem,Check())
   public: bool Check();
   public: bool CheckForTesting();
   public: bool CheckForTestingSAGON(double &treshold, int &levelNumber,ENUM_SIGN &sign);

   public: double _start;
   public: double _finish;

   public: double _left;
   public: double _leftLong;
   public: double _leftShort;
   public: ENUM_SIGN _sign;
   public: ENUM_FUNCTION _right;
   public: double _p;
   private: double ValueRight();
   private: bool _value;
   public: int maxIndex;
   public: int index;

   public: double _valueIndicator;//переменные тоже бы не плодить(наследование нужно по правильному)
   public: double _valueIndicatorForSAGON;//ну и переименовал бы я переменную например в treshold
                                          //назвал так чтобы хоть какое-то однообразие было

   public: int _levelNumber;
};


bool CTest::Check(void)
{
   _p = _start + (_finish - _start) / maxIndex * (index - 1);
   double right = ValueRight();

   double p2 = _start + (_finish - _start) / maxIndex * (index);
   double right2 = 0;
   switch(_right)
   {
      case FUN_VARIABLE : right2 = p2; break;
      case FUN_POINT_ATR : right2 = PointATR((int)p2); break;
   }

   switch(_sign)
   {
      case SIGN_MORE : _value = _left > right; break;
      case SIGN_LESS : _value = _left < right; break;
      case SIGN_INTERVAL : _value = _left - right > DBL_EPSILON && _left - right2 < DBL_EPSILON; break;
      default : _value = false;
   }

   return _value;
}


bool CTest::CheckForTesting(void)
{
   _p = _valueIndicator;
   double right = ValueRight();

   switch(_sign)
   {
      case SIGN_MORE : _value = _left > right; break;
      case SIGN_LESS : _value = _left < right; break;
      default : _value = false;
   }

   return _value;
}


bool CTest::CheckForTestingSAGON(double &treshold, int &levelNumber,ENUM_SIGN &sign)
{
   treshold = _valueIndicatorForSAGON;
   levelNumber = _levelNumber;
   sign = _sign;

   _p = _valueIndicatorForSAGON;

   double right = ValueRight();

   switch(_sign)
   {
      case SIGN_MORE : _value = _left > right; break;
      case SIGN_LESS : _value = _left < right; break;
      default : _value = false;
   }

   return _value;
}


double CTest::ValueRight()
{
   switch(_right)
   {
      case FUN_VARIABLE:return _p;break;
      case FUN_POINT_ATR:return PointATR((int)_p);break;
   }
   return 0;
}
