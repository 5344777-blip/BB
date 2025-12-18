double numbersLastBarsInAverModel = 20;

class CArrayResultsModel : public CObject
{
   public: CArrayResultsModel();
   public: ~CArrayResultsModel();
   public: bool Add(double pred, int length);
   public: double GetAverPred(int currentWaveLength, int maxPeriodAverModel = 6, int requiredNumberBarsForAver = 3);
   public: double GetLengthAverPred(){return _lengthAverPred;};

   private: double _lengthAverPred;
   protected: CArrayDouble* _arrPredPrevModel;
   protected: CArrayInt* _arrLengthWavePrev;
};


CArrayResultsModel::CArrayResultsModel()
{
   _arrPredPrevModel = new CArrayDouble();
   _arrLengthWavePrev = new CArrayInt();
   _lengthAverPred = 0;
}


CArrayResultsModel::~CArrayResultsModel()
{
   delete _arrPredPrevModel;
   delete _arrLengthWavePrev;
}


bool CArrayResultsModel::Add(double pred, int length)
{
   if((pred < DBL_EPSILON) || (pred <= 0))
      return false;

   if(_arrPredPrevModel.Total() > numbersLastBarsInAverModel - 1)
   {
      _arrPredPrevModel.Delete(0);
      _arrLengthWavePrev.Delete(0);
   }

   bool isSuccessAdd = _arrPredPrevModel.Add(pred);
   _arrLengthWavePrev.Add(length);

   return  isSuccessAdd;
}


double CArrayResultsModel::GetAverPred(int currentWaveLength, int maxPeriodAverModel = 6, int requiredNumberBarsForAver = 3)
{
   double result = 0;
   double averSum = 0;
   int lengthArr = _arrPredPrevModel.Total();
   int lengthValidArr = 0;
   for(int i = 0; i < lengthArr; i++)
   {
      if(currentWaveLength - _arrLengthWavePrev.At(i) < maxPeriodAverModel)
      {
         averSum += _arrPredPrevModel.At(i);
         lengthValidArr ++;
      }
   }

   _lengthAverPred = lengthValidArr;

   if(lengthValidArr >= requiredNumberBarsForAver)
      result = averSum / lengthValidArr;

   return result;
}
