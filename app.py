import streamlit as st
import pandas as pd

st.title('Mi primera APP de ventas en docker')

#Carga de datos
df = pd.read_csv("data.csv")

st.write("""
# Visualización de datos

    Primeras Ventas
""")

st.dataframe(df)

st.bar_chart(df.set_index('producto')['ventas'])