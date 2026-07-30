for i in {1..100}
do
    bash scripts/shuf.sh > "scripts/results/shuf_$i.txt"
done
