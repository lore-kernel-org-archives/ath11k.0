Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9DB0606A339
	for <ath11k@archiver.kernel.org>; Sun,  6 Dec 2026 21:34:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Zf46iJ8U;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=Gllzang8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ZiCzUqDDrYAvRSBO+Oc90RQsB/tSbI8EnuSUc2w9vT8=; b=Zf46iJ8UuGogzp
	jz3OOjuHL/z8C3ZtRaQqnYMOcDFHu54QSZuExBs4cR+MaBw3AKusmmVLpDapWrpqgftGFoDAQvOZQ
	qqrXL0V9nt/2RDlwieZ8vi8hoIwH4TeQITtbH0VLOjsc0bEOYNTMxyP/DCG20icn4oAtEJGSbcyj+
	ZR7tytixYvNt3kW+YC7eWyw32jfvkwWA5dmF5j/XqfniY+WRQjNGn/UdD2BCmfxfflaUhe7eUsYCh
	DDmYRXd4zv3J83QxyFk5MqGrOzyMt2m7EZI7WHYFCQPolwYpz+EUQEQAS0xwbLI7K9MHKtLUfdAWJ
	WyMZT2Z9AvdaVx+DSN/g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaJsZ-000000045cV-27Jq;
	Sun, 06 Dec 2026 21:34:43 +0000
Received: from mail-ed1-x52a.google.com ([2a00:1450:4864:20::52a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaJsT-000000045Wi-4A1A
	for ath11k@lists.infradead.org;
	Sun, 06 Dec 2026 21:34:41 +0000
Received: by mail-ed1-x52a.google.com with SMTP id 4fb4d7f45d1cf-6bab10842f8so4032219a12.0
        for <ath11k@lists.infradead.org>; Sun, 06 Dec 2026 13:34:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796592876; x=1797197676; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZiCzUqDDrYAvRSBO+Oc90RQsB/tSbI8EnuSUc2w9vT8=;
        b=Gllzang8uyeu6mwmR6bR/wjuv9ITrp2FqN7R3kY6xUV+Y3JTaYMhq3axMog33xlKd6
         7TKwFdp0bwOybpEX1tEDLPYlmaFpU4l7zcKn0MTfqM1VI57HLHsrpCFIImkMhsOcCKnR
         Uk6igaE08CXiYqYPLdUe1EcRygSqEtqycT+BYnpr87gx4eVsdKN8lfKXDK12Dx+4RtEW
         84pvWxj5rMajITIZztBtCwo28FxtdBXXrmk0NTHroMr3yUFtZgANcjoEjMh4QPvoqmBf
         xP8Dj4W4wKsDxzhFF7cc50JuMHgT2CgiXDhdBnuQOi4CQOnFhgh/51vzpD2rTsye8Uyf
         JNwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796592876; x=1797197676;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZiCzUqDDrYAvRSBO+Oc90RQsB/tSbI8EnuSUc2w9vT8=;
        b=YC4NQojcQiU+Wawi9Jri3A8OzRjhbGMQGpavw+XzB7I//PVDA9aPzUm0e2ANl9OlOz
         rbL47nssv0amCQmbJctQhl12f/WFQyMMIgOXfHjlxxEHGsXmF1b3rcBH5J15Ik+8ljAr
         MoRmaLw2d0lEEEoAUHAiyJzdEXLd9em+nKIwRALk0ngsUIqsZuSlc0/r0Uf3V3llCUvO
         1T0K6hqWB77VPEXeELenLroKrvZ/B3+NcDMLoup8LHb9Ng65Zdt4oNK51H6tsZ6GrI7z
         Ko/kEKPXJaatCGcjBluMJMICWX4RQhyLO/hMR0NU0Z9b0Y5ZhDIlEbiEIlUW/6HLscnK
         m28A==
X-Forwarded-Encrypted: i=1; AL+hErF/4WPSN9uUnsY9kLdnMDaDjKiAnTLyeG+6nG33ykSbq6schQYo6LAZVP8FRAckSH1eoKG1UE8=@lists.infradead.org
X-Gm-Message-State: AB4q+uG4LQh2e/o6qZS8RtJOptk57Mf95R1zQOjcioMF4rGV9edxU5Tr
	4QS/4riXGx8RwJZ2R0Wo9cPiktpRoKnlBqwHiJ2jdWs/v6Uz6pmdBPbfDW8yAeMisw==
X-Gm-Gg: AZFdTZcDo9JtG8bQeXp4Npl4o5Dm22NhbWiilMt5dxjvuWWDB4GYFeV3pW6nS16MRVk
	VlOGX4Z3I/WgNqf2tP4pOSloIblQ6xo2eCA5EQKEH+BuX0cWS5f4E7Ljmxd6L6wZQa4ZpXEco/8
	fgUf0GD1u0BkQkhW0j5MSH3wWjf5QlN/CpKlOl3p/NC8y9n/uGcxIwos4pGonie7xQFZZsrTZ/z
	1qkwFI8ZKY1E18qqSgoPJ/x207ih1kRVN/MT4843+J2MyfAT2csynpFvkFmwHu8+KkfJFNApJdm
	CugWOdvLRVB9ozYsVmolw04cdse99v94AqsHhMICSYcd3UOPXVboGnKlolk/kO3w7xramLbE4VT
	1sJKTlcMrxAvjjSqCM3R5MwdYc+NrHIAQtRL9L0pISvBfCEeMaOY4i2uacbTQrFa9oGydLZbGvW
	yYbtTtZN9Hqj9Ak4obYMQb1oPfLpMdIB2/rXLM2R3Y0rCtstLB7EuszhisnZLypMOM0Qmg385fv
	zSW7DGW4X2h1pPczIQ0n2S2x6I0USc3JmYnCIz4fWY3EEa7lpIGh9pauqWPVGrqwvjXPoZZkIa7
	ZplHQSCDL3BMPF3Mi34gV0mp0wSg74zV8yPShB8HzbHWq5q4Z0s9eO6bY08NWtlqAwspmrjzCaE
	+NkPv50ezZPK0gNvJfeaxC2Daj/RYnmTFew5TfOcNHzkNkjgFMWg5FcNl1PTTntpfW1aoW/MSf1
	iFhDC8h3Ig/TL1SL7FEGL5IqEHIIBmhxCoArIebwV+2U+0MtaLXPohR5Z6tX+CXGKM+DPOhnJAJ
	5PyaHXrIbyj5+R25nWQbShpEKX/SxijzCA9TMF4PsBIry+lZpl0vY+vxCNrmBFi/QonrOrZFS1p
	R8GHv/ZFrERpVQSKJH8UENNCH9T7laOT2O3WM6ZxUHk=
X-Received: by 2002:aa7:d7ca:0:b0:6a9:8863:ada4 with SMTP id 4fb4d7f45d1cf-6bc9c465f10mr5163807a12.3.1796592876245;
        Sun, 06 Dec 2026 13:34:36 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff5b2.dip0.t-ipconnect.de. [84.175.245.178])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbbeb41a9sm2862046a12.5.2026.12.06.13.34.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 13:34:35 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org,
	Jeff Johnson <jjohnson@kernel.org>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Felix Fietkau <nbd@nbd.name>,
	=?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>,
	=?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@redhat.com>,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH wireless-next v3 1/8] wifi: mac80211: compute the airtime estimate in 64 bits
Date: Sun,  6 Dec 2026 22:34:26 +0100
Message-ID: <20261206213433.2093409-2-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206213433.2093409-1-julius@bairaktaris.de>
References: <20261206213433.2093409-1-julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_133439_579685_FB03C804 
X-CRM114-Status: UNSURE (   8.54  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-19.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ieee80211_calc_rx_airtime() and ieee80211_rate_expected_tx_airtime()
multiply the duration of an AVG_PKT_SIZE frame, in 1/1024 us, by the
frame length in a u32. The product is the airtime in us times 2^20, so
it wraps once the airtime reaches 4096 us. At HT MCS0 a 4096 byte
A-MPDU comes out as 945 us instead of 5041 us.

mt76x0, mt76x2 and mt7603 compute RX airtime in software and pass the
length of a whole A-MPDU to ieee80211_calc_rx_airtime(), so a station
that sends at a low rate is charged a fraction of its airtime.

Do the multiplication in 64 bits. Where it did not wrap, the result is
the same.

Found by the hosted Sashiko review of v1.

Fixes: db3e1c40cf2f ("mac80211: Import airtime calculation code from mt76")
Fixes: f01cfbaf9b29 ("mac80211: improve AQL aggregation estimation for low data rates")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v3:
- No change.

v2:
- New. The GSO estimate of v1 1/4 wrapped here.

 net/mac80211/airtime.c | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/net/mac80211/airtime.c b/net/mac80211/airtime.c
index ee5dc524347ce..55bc451d4a9de 100644
--- a/net/mac80211/airtime.c
+++ b/net/mac80211/airtime.c
@@ -616,9 +616,7 @@ u32 ieee80211_calc_rx_airtime(struct ieee80211_hw *hw,
 	if (!duration)
 		return 0;
 
-	duration *= len;
-	duration /= AVG_PKT_SIZE;
-	duration /= 1024;
+	duration = div_u64(mul_u32_u32(duration, len), AVG_PKT_SIZE * 1024);
 
 	return duration + overhead;
 }
@@ -813,8 +811,7 @@ u32 ieee80211_rate_expected_tx_airtime(struct ieee80211_hw *hw,
 	else
 		agg_shift = 6;
 
-	duration *= len;
-	duration /= AVG_PKT_SIZE;
+	duration = div_u64(mul_u32_u32(duration, len), AVG_PKT_SIZE);
 	duration += (overhead * 1024 >> agg_shift);
 
 	return duration;
-- 
2.53.0


