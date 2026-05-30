n=int(input("Enter the number of elements: "))
a=[0]*(n+1)
print("Enter the elements: ")
for i in range(1,n+1):
    a[i]=int(input())
x=int(input("Enter the value of x: "))
y=int(input("Enter the value of y: "))
p=[0]*(n+1)
for i in range(1,n+1):
    if i-y>=1:
        p[i]=a[i]+p[i-y]
    else:
        p[i]=a[i]
ans=[]
for i in range(1,n+1):
    start=i-(x-1)*y
    if start>=1:
        g=p[i]
        if start-y>=1:
            g=g-p[start-y]
        ans=min(ans,g)
        
        
print(ans)
