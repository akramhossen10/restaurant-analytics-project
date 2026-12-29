from pathlib import Path
import pandas as pd, numpy as np
from scipy import stats
root=Path(__file__).resolve().parents[1]
o=pd.read_csv(root/'data/raw/orders.csv',parse_dates=['order_datetime'])
d=pd.read_csv(root/'data/raw/order_details.csv')
assert o.order_id.is_unique and d.order_detail_id.is_unique
assert d.quantity.gt(0).all() and d.net_line_revenue_eur.ge(0).all()
f=d.groupby('order_id',as_index=False).agg(revenue=('net_line_revenue_eur','sum'),food_cost=('estimated_food_cost_eur','sum')).merge(o,on='order_id')
f['gross_profit']=f.revenue-f.food_cost
f['month']=f.order_datetime.dt.month
f['season']=np.where(f.month.between(4,7),'Low Season',np.where(f.month==8,'Recovery','High Season'))
monthly=f.groupby(['month','season'],as_index=False).agg(revenue=('revenue','sum'),orders=('order_id','nunique'))
monthly['aov']=monthly.revenue/monthly.orders
hi=f.loc[f.season=='High Season','revenue']; lo=f.loc[f.season=='Low Season','revenue']
print('Net revenue:',round(f.revenue.sum(),2),'Orders:',f.order_id.nunique(),'AOV:',round(f.revenue.mean(),2))
print('Welch t-test p-value:',stats.ttest_ind(hi,lo,equal_var=False).pvalue)
print('Party size vs order revenue Pearson r:',f[['party_size','revenue']].corr().iloc[0,1])
print('Revenue descriptive stats:',f.revenue.describe())
monthly.to_csv(root/'data/processed/monthly_kpis.csv',index=False)
