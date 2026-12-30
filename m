Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 565D2606A31F
	for <ath11k@archiver.kernel.org>; Wed, 30 Dec 2026 02:10:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vD+NeTLW;
	dkim=pass (2048-bit key, unprotected) header.d=segob.gob.mx header.i=@segob.gob.mx header.a=rsa-sha256 header.s=TM-DKIM-20210529143418 header.b=YK12JFr6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:Message-ID:Date:Subject:To:From:Cc:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=Mj/DakdU0ezb6sU/1T84a3CHrnDLvDKALTKRZpb23Iw=; b=vD+NeTLWP/QZ4AwnIy6Gi0cp0J
	+Aou+h0y+JDUx+kZOuF1pJYIl6+1hKSle63oYilpO1Mq1JWs32GKduIzGFbwZ2t6A/J/ervnpsvnj
	57KKd8RuEr3rJwhCSPQHS5QL8lJ+GqZa2iOribIsUCFd+YO5OSPo5AQRTjbE5Hlg5pz6ALmI8ZyMj
	d4TLJ1WKnSfela2jfalYIRhoPUZxeKx48SmeFCalG9UNtqH730TQ6Npc12i1RiMyztlkGK62OkjpD
	NBKVvy+tlrQCOnTKbugs09ABbFlv7bhXBkaZMgPVhT64ueY6TGhAhK7pX0zyaJVaZSE1hQYCQa4DZ
	MXRT22+g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xij9S-00000004v4D-2LKn;
	Wed, 30 Dec 2026 02:10:54 +0000
Received: from repost01.tmes.trendmicro.com ([18.208.22.148])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xij9P-00000004v34-3zD5
	for ath11k@lists.infradead.org;
	Wed, 30 Dec 2026 02:10:53 +0000
Received: from 187.218.29.253_.trendmicro.com (unknown [192.168.171.195])
	by repost01.tmes.trendmicro.com (Postfix) with SMTP id 40448C000550
	for <ath11k@lists.infradead.org>; Wed, 30 Dec 2026 02:10:49 +0000 (UTC)
X-TM-MAIL-RECEIVED-TIME: 1798596643.152000
X-TM-MAIL-UUID: 0a5b9aab-934a-48ad-bc8c-016de9b9dcac
Received: from correoweb.segob.gob.mx (unknown [187.218.29.253])
	by repre01.tmes.trendmicro.com (Trend Micro Email Security) with ESMTPS id 25417C000428
	for <ath11k@lists.infradead.org>; Wed, 30 Dec 2026 02:10:42 +0000 (UTC)
Received: from SGCEI-MBX03.secgob.gob.mx (10.2.56.22) by
 SGCEI-MBX02.secgob.gob.mx (10.2.56.21) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.1748.39; Tue, 29 Dec 2026 19:41:51 -0600
Received: from [10.0.10.83] (10.2.56.14) by correoweb.segob.gob.mx
 (10.2.56.22) with Microsoft SMTP Server id 15.2.1748.39 via Frontend
 Transport; Tue, 29 Dec 2026 19:41:50 -0600
From: Sarah Lancashire <www@segob.gob.mx>
To: <ath11k@lists.infradead.org>
Subject: =?utf-8?b?4KS14KS/4KS34KSvOiDgpIbgpKrgpJXgpYsg4KSt4KWB4KSX4KSk4KS+?=
 =?utf-8?b?4KSoIOCkleClhyDgpLjgpILgpKzgpILgpKcg4KSu4KWH4KSCLCDgpLXgpL/gpLU=?=
 =?utf-8?b?4KSw4KSjIOCkleClhyDgpLLgpL/gpI8g4KSJ4KSk4KWN4KSk4KSwIOCkpuClhw==?=
 =?utf-8?b?4KSC4KWk?=
Date: Wed, 30 Dec 2026 02:41:53 +0100
Message-ID: <179859491352.1124.14195520353454419546@segob.gob.mx>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-TM-AS-ERS: 187.218.29.253-0.0.0.0
X-TMASE-Version: StarCloud-1.3-9.2.1014-30412.003
X-TMASE-Result: 10-3.176300-4.500000
X-TMASE-MatchedRID: NdUk2cVEpTYUBk6bcjLh2tVqhd6k0DmdyfjF8MS6pxVBRmUI+A4g/LWL
	IdIxkpCPsmznRYeE6hqNfczRoWaFQ7hhbcg8GUOa0Gn0wMvcnm9WPx536TZMQP05USGGnYJJ+cK
	0urbXUvViyuQOZndK/eaOLqeqLSisrIb1ErZspKx3m+zkUX5nnC77SjLif/8NnUMd2b0ZX2VhPh
	Lr6FkJ2A==
X-TMASE-XGENCLOUD: 90f68ab2-2246-4aef-bdcd-13a41ec44b8e-0-0-200-0
X-TM-Deliver-Signature: EC3197BDCAF78E5550AF19E4FD774282
X-TM-Addin-Auth: ZHsY4XTCiaRMAOC6OY4yml2hRPpW4xzVj7vc+qDUsLlGcoaVbFjN/kp4b6N
	1UUMAmEOG6xnCwUi7zWaBWCWIFms/C52wMbBurtVpYuHKa3wUCcbNBGu8lKJrLvf3pOzwNIm9xb
	YKBwFUWTtL4nuc+rV65AZlml0jaopkCCK5BDX19XtD8jd8fVMPD6AG5gFGV2LzWQtIhioKhyMVd
	SsIEQSOrFoF0SLj62XskpyJ/sQ3ezH+4b7QTJDhCXLoQ4oglB1mz2hvcqOp6Gd3c8jlo66vOdRI
	2WmW3L5+cmsAhyRrKf4rl8KRRftqkKbZBgHs.sbux2xkfDG3qC2A0pRo/lto6x0tz2zbC3TDiz6
	byZAuj8tDrIXZDnEYYDkfDMiatCIkj8nOAccT+5H6athXGpFPu29Ia5/3n2kg6q7OQm2wR8CLPB
	CU+iKoYs5YpLHt0n9GXUb+BuA2MJKtLGCdWdNx6EujLmVta7WmOuszzyIkMmo9pZP/dXV/i/rx7
	b9VMGBBhpAbTcQitgFtVyD+K9mOZ5LFGJ3HWIvvIIiKxEQndRM0zDGGU2KbMbLsy2/yBxDSIRa2
	fprPfrF6qZkHGoKUfO1yLnbPncn7YsqmFQSYxPTyYF32bKjKrNwWc3pOaTThj+R1Fm5xZ9/jzZp
	tz3w==
X-TM-Addin-ProductCode: EMS
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=segob.gob.mx;
	s=TM-DKIM-20210529143418; t=1798596649;
	bh=Mj/DakdU0ezb6sU/1T84a3CHrnDLvDKALTKRZpb23Iw=; l=2748;
	h=From:To:Date;
	b=YK12JFr696NkNcaEhogJT21lmD2L5bZ92kqMrdMoXXen1ONALM9FrH9lQJXI3P3We
	 EO8uLqWtZVXD6T/tGW7xtmJrH7zHf/TTcQqZ/uRLTPI8yQC/vT0u4wlRrdaKwEE+NW
	 W1nIteDNguYki0Cg3qIdl6aeAFissxWVb0NEYsrKXuHVPJ55npW6Bg2p9UiwDLOYcM
	 AppXjyC2OqdEBnnbNW3Geyw6aVJLQFOCroeCeuGc7OurnBRwjhJ2pCZGhX+GN3KCMZ
	 lf3Ybf+NGPuVKCQc5nmW67FfxnriSTdMrN3vGC0AtWBxGdhIHCcqhTVpJwVTmAfUYt
	 1SAKx6SPeGq/w==
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_181052_064329_B7C95A44 
X-CRM114-Status: UNSURE (   0.69  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -0.2 (/)
X-BeenThere: ath11k@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <ath11k.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/ath11k/>
List-Post: <mailto:ath11k@lists.infradead.org>
List-Help: <mailto:ath11k-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/ath11k>,
 <mailto:ath11k-request@lists.infradead.org?subject=subscribe>
Reply-To: Sarah Lancashire <carlocasa@i-ken.org>
Sender: "ath11k" <ath11k-bounces@lists.infradead.org>
X-Spam-Status: No, score=-4.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,LOTS_OF_MONEY,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

4KS14KS/4KS34KSvOiDgpIbgpKrgpJXgpYsg4KSt4KWB4KSX4KSk4KS+4KSoIOCkleClhyDgpLjg
pILgpKzgpILgpKcg4KSu4KWH4KSCLCDgpLXgpL/gpLXgpLDgpKMg4KSV4KWHIOCksuCkv+CkjyDg
pIngpKTgpY3gpKTgpLAg4KSm4KWH4KSC4KWkCgrgpLDgpYfgpKvgpLDgpYfgpILgpLgg4KSo4KSC
4KSs4KSwOiBDUC9XQi1GUi8yMC1FVTgKCuCkuOClgeCkquCljeCksOCkreCkvuCkpCwKCuCkueCk
ruClh+CkgiDgpKrgpJXgpY3gpJXgpL4g4KSo4KS54KWA4KSCIOCkquCkpOCkviDgpJXgpL8g4KSG
4KSq4KSV4KWLIOCkueCkruCkvuCksOCkviDgpKrgpL/gpJvgpLLgpL4g4KSF4KSC4KSX4KWN4KSw
4KWH4KSc4KS84KWAIOCkuOCkguCkpuClh+CktiDgpK7gpL/gpLLgpL4g4KSv4KS+IOCkqOCkueCl
gOCkgiwg4KSy4KWH4KSV4KS/4KSoIOCkueCkriDgpIfgpLgg4KSu4KS+4KSn4KWN4KSv4KSuIOCk
uOClhyDgpIbgpKrgpJXgpYsg4KSs4KSn4KS+4KSIIOCkpuClh+CkqOCkviDgpJrgpL7gpLngpKTg
pYcg4KS54KWI4KSCIOCklOCksCDgpLjgpYLgpJrgpL/gpKQg4KSV4KSw4KSo4KS+IOCkmuCkvuCk
ueCkpOClhyDgpLngpYjgpIIg4KSV4KS/IOCkteCkv+CkreCkv+CkqOCljeCkqCDgpLjgpILgpJfg
pKDgpKjgpYvgpIIg4KSU4KSwIOCkteCkv+CkpOCljeCkpOClgOCkryDgpLjgpILgpLjgpY3gpKXg
pL7gpKjgpYvgpIIg4KSu4KWH4KSCIOCkruCljOCknOClguCkpiDgpLjgpK3gpYAg4KSy4KS+4KS1
4KS+4KSw4KS/4KS4IOCkq+CkguCkoeCli+CkgiDgpJXgpYAg4KSX4KS54KSoIOCkuOCkruClgOCk
leCljeCkt+CkviDgpJTgpLAg4KSv4KWC4KSw4KWL4KSq4KWA4KSvIOCkuOCkguCkmCAoRXVyb3Bl
YW4gVW5pb24pIOCkleClhyDgpJHgpKHgpL/gpJ/gpLAg4KSV4KWAIOCkruClguCksuCljeCkr+Ck
vuCkguCkleCkqCDgpLDgpL/gpKrgpYvgpLDgpY3gpJ8g4KSV4KWHIOCkhuCkp+CkvuCksCDgpKrg
pLAsIOCkhuCkquCkleCkviDgpIjgpK7gpYfgpLIg4KS14KS/4KS14KSw4KSjIOCkueCkruCkvuCk
sOClhyDgpJXgpL7gpLDgpY3gpK/gpL7gpLLgpK8g4KSV4KWLIOCkreClh+CknOCkviDgpJfgpK/g
pL4g4KS54KWI4KWkIOCkh+CkuOCkleClhyDgpKTgpLngpKQsIOKCrDEsODUwLDAwMC4wMCBFVVIg
4KSV4KWAIOCksOCkvuCktuCkvyDgpIbgpKrgpJXgpYcg4KSm4KWH4KS2IOCkruClh+CkgiDgpIbg
pKrgpJXgpYcg4KSs4KWI4KSC4KSVIOCkluCkvuCkpOClhyDgpK7gpYfgpIIg4KSk4KWB4KSw4KSC
4KSkIOCkn+CljeCksOCkvuCkguCkuOCkq+CksCDgpJXgpYAg4KSc4KS+4KSo4KWAIOCkueCliOCl
pAoK4oKsMSw4NTAsMDAwLjAwIEVVUiDgpJXgpYAg4KSv4KS5IOCksOCkvuCktuCkvyDgpKTgpYHg
pLDgpILgpKQg4KSq4KWN4KSw4KS+4KSq4KWN4KSkIOCkleCksOCkqOClhyDgpJXgpYcg4KSy4KS/
4KSPLCDgpJXgpYPgpKrgpK/gpL4g4KSG4KScIOCkueClgCDgpIXgpKrgpKjgpYAg4KSq4KS44KSC
4KSm4KWA4KSm4KS+IOCkreCkvuCkt+CkviDgpK7gpYfgpIIg4KSF4KSq4KSo4KS+IOCkn+Clh+Ck
suClgOCkq+Cli+CkqCDgpKjgpILgpKzgpLAg4KSy4KS/4KSW4KSV4KSwIOCkueCkruClh+CkgiDg
pIngpKTgpY3gpKTgpLAg4KSm4KWH4KSC4KWkIOCkh+CkuOCkuOClhyDgpLngpK7gpL7gpLDgpYAg
4KSq4KWH4KSu4KWH4KSC4KSfIOCkoeCkvuCkr+CksOClh+CkleCljeCkn+CksCwg4KS24KWN4KSw
4KWA4KSu4KSk4KWAIOCkruCkvuCksOCljeCkl+CksOClh+CknyDgpLLgpYfgpLXgpYfgpJ8sIOCk
huCkquCkuOClhyDgpLjgpYDgpKfgpYcg4KS44KSC4KSq4KSw4KWN4KSVIOCkleCksCDgpLjgpJXg
pYfgpILgpJfgpYDgpaQKCuCkj+CklSDgpKzgpL7gpLAg4KSr4KS/4KSwLCDgpKzgpKfgpL7gpIgg
4KS54KWLIQoK4KS44KS+4KSm4KSwLArgpKvgpL7gpIfgpKjgpYfgpILgpLbgpL/gpK/gpLIg4KS4
4KSw4KWN4KS14KS/4KS44KWH4KScLCDgpK/gpYLgpKjgpL7gpIfgpJ/gpYfgpKEg4KSV4KS/4KSC
4KSX4KSh4KSuCg==

