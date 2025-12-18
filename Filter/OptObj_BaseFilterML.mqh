class COptObj_BaseFilterML:public COptObj_BaseFilter
{
   public: COptObj_BaseFilterML(COptObj_BaseFilterAll* ptrFilterAll);
   public: ~COptObj_BaseFilterML(){delete(GetPointer(_numberML));};
   protected: void GetFilters();
   protected: virtual void AddNumberML() = 0;
   protected: void CreateAndAdd_P1();
   protected: CArrayInt* _numberML;
   protected: COptObj_BaseFilterAll* _ptrFilterAll;
   public: virtual void AddSubTest(){};
   public: void SetThreshold();
};


COptObj_BaseFilterML::COptObj_BaseFilterML(COptObj_BaseFilterAll* ptrFilterAll)
{
   _filterType = FILTERS_ML;
   _ptrFilterAll = ptrFilterAll;
   _numberML = new CArrayInt();
   SetMode();

};


void COptObj_BaseFilterML::GetFilters()
{
   _ptrFilterAll.CArrFilter:: CreateAndAdd();
   for(int i = 0; i < _ptrFilterAll.TotalFilter(); i++)
   {
      _arrayFilter.Add(_ptrFilterAll.At(i));
   };
};


void COptObj_BaseFilterML::CreateAndAdd_P1()
{
   AddNumberML();
   GetFilters();
};


void COptObj_BaseFilterML::SetThreshold()
{
      _stopMinus = INT_MIN;
      _stopPlus = INT_MIN;
      _stopMix = INT_MIN;
      _tradeMinus = INT_MAX;
      _tradePlus = INT_MAX;
      _tradeMix = INT_MAX;
      _maxMinus = INT_MAX;
      _maxPLus = INT_MAX;
};
