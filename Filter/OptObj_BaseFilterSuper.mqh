class COptObj_BaseFilterSuper:public COptObj_BaseFilter
{
   public: COptObj_BaseFilterSuper(COptObj_BaseFilterAll* ptrFilterAll);
   public: ~COptObj_BaseFilterSuper(){delete(GetPointer(_numberSuper));};
   protected: void GetFilters();
   protected: virtual void AddNumberSuper() = 0;
   protected: void CreateAndAdd_P1();
   protected: CArrayInt* _numberSuper;
   protected: COptObj_BaseFilterAll* _ptrFilterAll;
};


COptObj_BaseFilterSuper::COptObj_BaseFilterSuper(COptObj_BaseFilterAll* ptrFilterAll)
{
   _filterType = FILTERS_SUPER;
   _ptrFilterAll = ptrFilterAll;
   _numberSuper = new CArrayInt();
   SetMode();

};


void COptObj_BaseFilterSuper::GetFilters()
{
   _ptrFilterAll.CArrFilter:: CreateAndAdd();
   for(int i = 0; i < _ptrFilterAll.TotalFilter(); i++)
   {
      _arrayFilter.Add(_ptrFilterAll.At(i));
      //_arrayFilter.At(i).SetTurnOn(false);
   };
   //for(int i = 0; i < _numberSuper.Total(); i++)
   //{
   //   _arrayFilter.At(_numberSuper[i]).SetTurnOn(false);
   //};
};


void COptObj_BaseFilterSuper::CreateAndAdd_P1()
{
   AddNumberSuper();
   GetFilters();
};
