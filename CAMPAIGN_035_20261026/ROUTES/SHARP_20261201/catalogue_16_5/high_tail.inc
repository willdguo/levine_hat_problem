    // For the last two annihilator generators x,y, partition its words as
    // H, H+x, H+y, H+x+y. Their three marginal sums depend only on the
    // corresponding lift, not on how it is expressed as a sum x+y.
    std::vector<std::array<int,2>> chunk_score;
    std::vector<unsigned char> chunk_valid;
    int screening_price=1;
    void finish_last_two(const std::vector<int>& normals,int depth,
                         std::array<int,16>& terms,int count,int total) {
        const int a=normals[depth], b=normals[depth+1];
        const std::array<int,3> letters{a,b,a^b};
        std::array<std::array<int,2>,3> mx{};
        int paid=0;
        for(int j=0;j<count;++j)paid+=filter_values[terms[j]][screening_price];
        chunk_valid.assign(size,0);
        chunk_score.resize(size);
        for(int side=0;side<3;++side) {
            mx[side]={-1000000000,-1000000000};
            for(int z:branches[letters[side]]) {
                int f=0,g=0;
                bool ok=true;
                for(int i=0;i<count;++i) {
                    const int u=z^terms[i];
                    if(!lift_ok[u]) {ok=false;break;}
                    f+=fourier[u].total;
                    g+=filter_values[u][screening_price];
                }
                if(!ok) continue;
                chunk_valid[z]=1;chunk_score[z]={f,g};
                mx[side][0]=std::max(mx[side][0],f);
                mx[side][1]=std::max(mx[side][1],g);
            }
            if(mx[side][0]==-1000000000) return;
        }
        if(total+mx[0][0]+mx[1][0]+mx[2][0]<=6*size ||
           paid+mx[0][1]+mx[1][1]+mx[2][1]<=32*size) return;
        for(int x:branches[a]) {
            if(!chunk_valid[x])continue;
            const int tx=total+chunk_score[x][0], px=paid+chunk_score[x][1];
            if(tx+mx[1][0]+mx[2][0]<=6*size || px+mx[1][1]+mx[2][1]<=32*size)continue;
            for(int i=0;i<count;++i)terms[count+i]=terms[i]^x;
            for(int y:branches[b]) {
                const int z=y^x;
                if(!chunk_valid[y] || !chunk_valid[z])continue;
                const int sum=tx+chunk_score[y][0]+chunk_score[z][0];
                if(sum<=6*size || px+chunk_score[y][1]+chunk_score[z][1]<=32*size)continue;
                for(int i=0;i<2*count;++i)terms[2*count+i]=terms[i]^y;
                inspect(terms,4*count,sum);
            }
        }
    }
