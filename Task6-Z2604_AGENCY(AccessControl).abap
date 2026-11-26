@EndUserText.label: 'Access Control'
@MappingRole: true
define role Z2604_AGENCY {
    grant
        select
            on
                Z2604_AGENCY
                    where
                     ( AgencyId ) =  aspect pfcg_auth( 
                        /LRN/AGCY,
                        /LRN/AGCY,
                        ACTVT = '03'
                      );
                        
}