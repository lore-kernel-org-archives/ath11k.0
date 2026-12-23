Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1045606A6BA
	for <ath11k@archiver.kernel.org>; Wed, 23 Dec 2026 12:21:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PXwJGXe1;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=GwDlstBp;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=FfpbDotQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=8nEpGk519CLIOm3v5m+2WJcOE5cHsHGlSRMopKygsrc=; b=PXwJGXe1FJqWQuMeZW7/iCeIRh
	LvOZvSzg9w605CtzuWKXJL25ne+StIaO/hBSicJXvY/BEsd0elOuUtM6tad9XhOzx1QMy74y+Rz+E
	HUqk0d99u7wKwhDJCPHZAgR2bh5IojBCSdqglvoOVHE7/9LY/OtI7Wvl96+3JJocugHwz1UIbzGE2
	xKiFSWROLc3EPr8H7om4LEnWVuoAMeY2iuP1tOLOdAj6ylfNly/44/77A4+eA8+DlGYozf5Azfq0q
	77nqX4V+yVxh3Sv0W5yyY2gVxJAQoM0kwuFSO7hz45OA2OScfFshsaIBxAaId3Nk/0VJhk4hdJZKq
	Y1ZKNNWw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLLu-0000000D9mM-3BEo;
	Wed, 23 Dec 2026 12:21:54 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLLq-0000000D9X5-3bQ2
	for ath11k@bombadil.infradead.org;
	Wed, 23 Dec 2026 12:21:51 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
	Content-Description:In-Reply-To:References;
	bh=8nEpGk519CLIOm3v5m+2WJcOE5cHsHGlSRMopKygsrc=; b=GwDlstBp5mapWaLIti8IKCzxle
	Z41w01p51yOoJdkDbuMv/p/TFtFnoG+uKdes4Wew4gE/obAwxiItfjOSSqy7n2CprYpX/8g71AxX6
	phlRtP5CDtkUp+WMMdhSSMDFRLEVybapCf1xxc29C6gZsvMJaxdapp/nkMgdj99I1my/84mGEdgj4
	tscyd7yp06Cxl9GDAOnKrEWPnXCUYqPR9H6wOQx86Qw5bT34MZOvsbCKJ/bpaOLjSbE/MU40rDSM9
	E5t1Xpp1Sxco28X3ztJvKmOKTBUtVlmQZqyVWxx55AnuwaDhBdWEw/kWkl/PuW9TvTDp6qQ3qEMm0
	/TzYl7zA==;
Received: from mail-ej1-f50.google.com ([209.85.218.50])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLLj-0000000CBAL-30Gj
	for ath11k@lists.infradead.org;
	Wed, 23 Dec 2026 12:21:47 +0000
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c56ac34384bso301029866b.0
        for <ath11k@lists.infradead.org>; Wed, 23 Dec 2026 04:21:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798028500; x=1798633300; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=8nEpGk519CLIOm3v5m+2WJcOE5cHsHGlSRMopKygsrc=;
        b=FfpbDotQemiLHpqYnEvZtUD3pHvTZK45ugNHco97yIHhRoH1lrabVze7xUjh+4klwr
         C8RICPR+7ghlnkpF/N8gwExOjqYut/nv/me5PU46LVZW3uU/B8uLBeLaX8D3EWH127dA
         C3CQVhTx8m4QElRX+pfrSJZNUcCG+zV77FC2fkjXoaOz4ZrnmrGAd4WpARQV3/Xfs1LA
         GlzPs8mCNT9g0QTsEKG3/NMHHsXbAH/avowsRckySRSzpX3tHLCM7i8HO7eR7GKqsBzV
         JPQNZSvFJjfhiufmx2nT9eq/kjC0RFIwvf+jijFkQ47Ya5qH8JAVn72BxVpjrS7qXYW2
         hNVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028500; x=1798633300;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8nEpGk519CLIOm3v5m+2WJcOE5cHsHGlSRMopKygsrc=;
        b=mi6mLNKa/YA5jspiFtf9+wpkDlwUK92LVn9SRuNVkqweXXUu8j9tAJgeMuLzikMbTN
         y00OCQdJ339GgpvSJwkWbV3aZRHkCOWfLjeO88LYnRo3dEBT1WDcy5AtdCj3TmCsQyrl
         YS0PE3hGH0lI3FNQOX375FQiQrs/nv4DxoCjJUOuJVA2I7NuBg1+3r4BpSrX681Uhv9A
         ZXnqJlC842zTlAcMlOGyqVfcbw6RhLqOYJtcXWeDFP8/N+IpCjdnARnEXmsDIup2/WFP
         kMy2pjKTA03VIjsqnFfUvMzkq3ff8RcWpgIWp23GyElt//vbxnadwqpTUloYqeKoVD+u
         CWyg==
X-Forwarded-Encrypted: i=1; AL+hErE+P3zcBuB/xXZJfygYfPdqd9ajLmufQuP+AXQ39IWewpcakKEQmNzFUekR/CIHLdFiV31vUjU=@lists.infradead.org
X-Gm-Message-State: AB4q+uGNfFo5x1UvA9EtcdTKj+vxe1gOjGxscYk7Pbbw9tv+PU4fQALl
	hcYMt2C56Z/AoCTx5J8vpmhY2NR3L1XkP80Agbj0UmKygN5VP1ZtXtlna5+zRzBiEQ==
X-Gm-Gg: AZFdTZe6Dpur1o7zHdVHH0R5VEiWKy5clMdiVRgaReyktmtGnrzXoF2KPByXBXxarI/
	fN2jKMgDexfZX/5A69p3RUg/L5RJ/7Srfbhw286zYpsIxdyy+xWN26wbUzk+YH156KWQmGyr4Cy
	r8unpJWrtGUyjQ/mkJfWTxV3GTc3GZqeWG9RymuF7bLCu94LsueSnG6AdYhz2V5x1FjJFQHmc3f
	5vGecvygFPuDC4pVhzvDG4HKIdSGTLzIY1kWY0UqdWDhe21ruIP8pC6XLq5Si+UVqhF2Gyo9ycp
	x1hjWERxxbmeNFM9jATznEBoXrT2ekvoW2UcyQPR8z44hZSzc0LpuE4LiiwzZZePSo8m9smbuEJ
	DBXLn0lcBk2+2dhkUEOjITscgttKixceZ0vS9fXrkv6sXLYmSx6sDpovzNXSC7G7rYCIjOsp8LW
	ExXudxzNm750774JdS3dJV0xikLivLm9umfABVD+VpTxddGB2Cb1rx4GUcT0ic/raPXoM6LXqYl
	Uu3MiAHK963+4H0wZaTJeM0E8yqRb4W7X5vPcbFIQ1L3xiGGOif/0LPAQD2bedyWiw0WLQ9cXmw
	iI82CdqthUDEhksfO/sqhcaxRdya4l1KEy1iKZacjPnNMNHNRaUEp66hqYFH2SXan+iWSN8qvjJ
	mdJ6qfKAoSw0cg9TiEhL9ss8p/j7aS20Jl44zSBcB1m3S1gUOmim/TtpBuIfFQT8QocGJPVeMZE
	6sFOdkRfgQZ6DPrmkM0LZpqu37m+QPJE+aBc5OnnoKi65mYBnU6G28456Xbo4F5n7lhTxjCHzcC
	OBZtq+p+SSY6FC2oqjaHoyKpdoNqmhe8tz2dMEUJitNpMxdHYqZ+uMGXs57iL8kIeclJjKBPG39
	OEJONqNTxOOLw+sCxuIrgd0WwEDsJolC7MexODwS/9bpJ21ehh+5RQY=
X-Received: by 2002:a17:907:7295:b0:c55:4d56:2283 with SMTP id a640c23a62f3a-c59ea8256bcmr374029966b.28.1798028500091;
        Wed, 23 Dec 2026 04:21:40 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6cf94c8ecbesm3016221a12.30.2026.12.23.04.21.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:21:39 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Kalle Valo <kvalo@kernel.org>,
	Muna Sinada <quic_msinada@quicinc.com>,
	Pradeep Kumar Chitrapu <quic_pradeepc@quicinc.com>,
	Sven Eckelmann <sven@narfation.org>,
	P Praneesh <praneesh.p@oss.qualcomm.com>,
	Carl Huang <quic_cjhuang@quicinc.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	John Crispin <john@phrozen.org>,
	Shashidhar Lakkavalli <slakkavalli@datto.com>
Subject: [PATCH ath-next 0/6] wifi: ath11k, ath12k: capability fixes
Date: Wed, 23 Dec 2026 13:21:32 +0100
Message-ID: <cover.1798010039.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_122146_287347_EBAB613F 
X-CRM114-Status: UNSURE (   8.38  )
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
Sender: "ath11k" <ath11k-bounces@lists.infradead.org>
X-Spam-Status: No, score=-15.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ath11k and ath12k announce some capabilities wrong: the number of streams
they receive when the antenna mask is not the same for both directions, the
maximum A-MPDU length of a mesh interface, and in ath11k broadcast TWT,
which the driver does not have. 5/6 checks a length before ath11k reads the
service bitmap of the firmware. It is hardening, I know of no firmware that
sends a short one.

I found these bugs in a code review with an LLM (Claude).

On IPQ8074 hw2.0 with WLAN.HK.2.12-01460, "iw phy" no longer lists
broadcast TWT for an HE access point, still lists the TWT responder, and
shows a maximum A-MPDU length exponent of 3 for a mesh point.

I used Claude (Anthropic) to help write these patches.

Julius Bairaktaris (6):
  wifi: ath11k: shift the receive chain mask by its own offset
  wifi: ath12k: use the receive chains for the HE receive MCS maps
  wifi: ath11k: keep the maximum A-MPDU length of mesh interfaces
  wifi: ath12k: keep the maximum A-MPDU length of mesh interfaces
  wifi: ath11k: check the length of the extended service bitmap
  wifi: ath11k: do not advertise broadcast TWT in AP mode

 drivers/net/wireless/ath/ath11k/mac.c |  8 ++++----
 drivers/net/wireless/ath/ath11k/wmi.c | 15 +++++++--------
 drivers/net/wireless/ath/ath12k/mac.c |  8 +++-----
 3 files changed, 14 insertions(+), 17 deletions(-)


base-commit: 6c17058df51333bde765894cdb421862187d8c9d
-- 
2.53.0


