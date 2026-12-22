Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA8D660A260B
	for <ath11k@archiver.kernel.org>; Tue, 22 Dec 2026 22:15:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bHOl5Z9B;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=bMTBRFI4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=6d69JRHFqgxgfccCzXaoT1Wd1En0H96yB9/yFuVi6EI=; b=bHOl5Z9BnZQK+u
	x+iqgfYRRtvxzK1vTwCUZ6/vxKzzMSN9p9176iWrmrxIpevlM/VclkKauGRGAH9UaLJc4EuKeFmFN
	CFA3yRbz1h7RfpK59ny1nPFD7wQA0PVwf9Gcgc9xpAVL2iuQZhgB/x9ztEWZtEW9UdQ1z3U77fjiQ
	uiMll+iGjU1Ij7x1ninvg6RhhMk/n1HWtmrbOkDM8ZNBtVa96QPWc8oCP4f9sakL/85eZn1188JDw
	K13eOxwSiLjo/OEkiRt+XcbPzxbf5ZpgRCLBw3MXGNGgShrK1yD30LrfvYAwekKdTfRQYiCYOEegD
	2Fw+iid5Nq7Hp4ZZvBug==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg892-0000000BgnJ-17lP;
	Tue, 22 Dec 2026 22:15:44 +0000
Received: from mail-ej1-x635.google.com ([2a00:1450:4864:20::635])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg88z-0000000BgkQ-3ejo
	for ath11k@lists.infradead.org;
	Tue, 22 Dec 2026 22:15:43 +0000
Received: by mail-ej1-x635.google.com with SMTP id a640c23a62f3a-c599d98db65so171406866b.1
        for <ath11k@lists.infradead.org>; Tue, 22 Dec 2026 14:15:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797977740; x=1798582540; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6d69JRHFqgxgfccCzXaoT1Wd1En0H96yB9/yFuVi6EI=;
        b=bMTBRFI421lSUbS1vGQaYe5y561h+iJeYRe26Koew3U9NFGHAp9WD8BasBfO45QQoi
         xYSP4q1wv9tmh8tNN0wgMPCGdG3lpmr0prDWI6qoXXURw4mZLbEtNl62rjXYOFEWN573
         6Em8XPf0+DXWXnE3heqQITtEPvgUkt51643nSYGbVLBLOOPOnbwNBIlL//dnSZE6Qfbr
         5I0VbjC9EnYmdhWrSBif4AL6Smy2vknmcF9uIhm51N2tn9hrrinaUs2+SaUNLZs7WB1b
         tVfq+uOtwJ2mLsaIa2t7RmK0AhZChYnJxmxeblP5r4ar6m/G5C63vJwzKUQQ8hteZGCr
         KiQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797977740; x=1798582540;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6d69JRHFqgxgfccCzXaoT1Wd1En0H96yB9/yFuVi6EI=;
        b=r2W0ZGbtTlWg7EsVYHV0Of/HUBtIN2j8QtneUF6+rsiR4kF1bwtIn84yg11u0jOILg
         vqnyGy+pIZB64FLLVMTQ7vQ4RyF3iP7jtNlhPLs/4BM/URGDTCzUZJcm6HDyZExf1YBm
         iwEueDTwyX07mxrIshSXuucpdcNNUaM2jB0KJURMjx2VQ4GmFXCvZHk4mLMZVefKShTF
         u8qqJuh57kdrVj7Iwk37xq9sek5YMoJtbbJYisCZqJLyHcF4oEVEFeeRX1hCs9gkNVtK
         ZgKl91+QuUQqGBGyjJf3w2yYh15JvA67GtDSXsEOeQJsnZv5JuiqXMtW7jTiAoSe18Zq
         Hirg==
X-Forwarded-Encrypted: i=1; AL+hErF0v2+IjmsTrpnxlRfq50yrrkTZ3eamVFX1CsLm8f9qbuCKUQ7RfGwT1xFmzf+fk4FC6leiY4Q=@lists.infradead.org
X-Gm-Message-State: AB4q+uGcr4wPw3yijCZrGUqJ+/XFB3/n+h+fl+jCHuPPDy5owJp1xrCW
	12VWTgtlmmslSJ0YJsz4XenXbvkdioQ0bEyoLG8ofRTgsZihv5nL2XE1UERx4twiMQ==
X-Gm-Gg: AZFdTZfJgzHgNbzVZvifZWUejrDkLacNeJ7HkSOV5y2mwXabmymS3O4H5xWVvNJo2bE
	RfwKMJkeW6s4YFy2UkHe05hCaOlG1WvDa0gp0eQhxxkgX+6osUPLOeBMeHdlGUaGiGtxgkDz0EY
	LaEM17M4LTu58JR2n+ZluxiDRDNQ7x4jkygp4aGH2b7MB2GWQPtKc1Vx5r5Ctzbv2BtG0ia24/X
	9LZA17K4/eQ05cFQvrHUS17YiY+7GSWKXiCX/O7WhnDOCUlzZJeibrtyCF0sD+RWq7ndZ4PAFpi
	3BKYomOW9UPytscRj6Y79nkXOwQJEM+x6GQ4csHXrWpYg3dR47y3xVs7KVUbdZf+wX7N8wmDUpS
	9Y0sRgAlLEz7xRtquJKjeZJfXEmOK+ngMTspKZstct4Nk5mwh/ncG1ltvyjTz6gvdHe0L6OQYzg
	XTmjRI8O4JLuaJdxq+JiP1aoMNH0islKJWrzsTOipiTICsPRBiTS4/zT3YOyD/ugyP1jBrRLuSP
	8F7Cy2LO0UqkAS7VBUGCbRNxBkYzUv9e37XeihSu06XkenjqV18XIz70cCctPRWec3wY/Mwvo0x
	lGElRZ+kX+3QPOHxqRxxFNv26JH9/kdwv9DwuAXl39PUctc+xaBSOWHliwhT3HiQZe7UhZuyX69
	yWvKhN04cypCoc6mYGtD1KKXnd7orfC9eq0xxjjH7i5DNJ8kpCf9uxSZhaSky0H6Thi04IaIks1
	XeSdltDMBZlmVXeaJfiR5IBXAuKMLi9FEru9taqKUbH60lYXAYCO2qLn0rOfzrSjKx9tp8TBSwd
	vwKAfMx3yFJn/ZbMfbmsWPoM6QQYBaDxb0kcEGjaRYbFN8uQ15IQ7rcIEhODTa9ommf3Oxr2iZ6
	LA5dkZOXbP2aC/oSBi+R+/EPTLLpzvM=
X-Received: by 2002:a17:907:ea6:b0:c55:5609:405d with SMTP id a640c23a62f3a-c59ea9401ecmr203277166b.40.1797977739858;
        Tue, 22 Dec 2026 14:15:39 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([207.22.62.70])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5f33b6sm280320566b.46.2026.12.22.14.15.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 14:15:39 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org,
	Jeff Johnson <jjohnson@kernel.org>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>,
	Felix Fietkau <nbd@nbd.name>,
	=?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>,
	=?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@redhat.com>,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH wireless-next v5 1/6] wifi: mac80211: compute the airtime estimate in 64 bits
Date: Tue, 22 Dec 2026 23:15:30 +0100
Message-ID: <20261222221535.3685834-2-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222221535.3685834-1-julius@bairaktaris.de>
References: <20261222221535.3685834-1-julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_141541_918339_D90A89E6 
X-CRM114-Status: GOOD (  10.24  )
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
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ieee80211_calc_rx_airtime() and ieee80211_rate_expected_tx_airtime()
multiply the duration of an AVG_PKT_SIZE frame, in 1/1024 us, by the
frame length in a u32. The product is the airtime in us times 2^20, so
it wraps once the airtime reaches 4096 us. At HT MCS0 a 4096 byte
A-MPDU comes out as 945 us instead of 5041 us.

mt76x0, mt76x2 and mt7603 compute RX airtime in software and pass the
length of a whole A-MPDU to ieee80211_calc_rx_airtime(), so a station
that sends A-MPDUs longer than 4 ms is charged a fraction of their
airtime. The TX estimate wraps for an A-MSDU of more than about 3300
bytes at HT MCS0.

Do the multiplication in 64 bits. Where it did not wrap, the result is
the same.

Fixes: db3e1c40cf2f ("mac80211: Import airtime calculation code from mt76")
Fixes: f01cfbaf9b29 ("mac80211: improve AQL aggregation estimation for low data rates")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v5:
- Describe the A-MPDU length that wraps, and the TX case, in the message.

v4:
- No change.

v3:
- No change.

v2:
- New.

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


