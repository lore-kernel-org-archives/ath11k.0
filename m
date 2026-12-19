Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5960606A683
	for <ath11k@archiver.kernel.org>; Sat, 19 Dec 2026 00:19:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lniq2fFw;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=pANc6V/8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=pabX7IbaxS09xBF9saIaqhNpVNgVJykR9E06xoxOv40=; b=lniq2fFwQ1f15o
	pPT4hI0vrTi1hSHei6LwYaBqdSQEUW+my66+jt0TQL1mA9KUlGB33CHMT4s0l5Dgj/crFXH4/KOjV
	0DrM4N7iigqszY6xkjkxtVqF6b0amvg0znjvWvjmyhykz64U801ytxoBP22Yed8phVclLIhPrN12b
	t3A4YiPUEplKpB2jOsc3zPzLanuBsWmMhy5szV0fedxQXdYAUzx21MjEnHPay/pEXOjHHs/q1OS82
	XeQTwAjzIFzawWsxzuZi4YPcti/qr3LYbe6XTr8adM9Ur36jX6s3o0mIbytF1OLBCmwPg9fa+bPw+
	orqJuXlJnFv7PE0an+TA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeiAU-00000003oEx-0Htl;
	Sat, 19 Dec 2026 00:19:22 +0000
Received: from mail-ed1-x535.google.com ([2a00:1450:4864:20::535])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeiAQ-00000003oAU-2qtu
	for ath11k@lists.infradead.org;
	Sat, 19 Dec 2026 00:19:20 +0000
Received: by mail-ed1-x535.google.com with SMTP id 4fb4d7f45d1cf-6c507d540a1so3434478a12.3
        for <ath11k@lists.infradead.org>; Fri, 18 Dec 2026 16:19:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797639557; x=1798244357; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pabX7IbaxS09xBF9saIaqhNpVNgVJykR9E06xoxOv40=;
        b=pANc6V/8Sv2Zt2rKobI+Qe137I/ALPGxo0bb5vK+DazPLjD56j5D2JXK2aSHtG5uSH
         X2pmYSbl3mSg6D+cQDADyxVWG6Kutemq5Ug01lA8RRY+PtqTp2LKw6dtU7vLUaKYSfxT
         KsgtH2XMg1KRejHiejSJL7tPJzGhLukmbxNudXIMskkD6SFdpIETN2UgLqYlxg65Ry1x
         VTJ+t92CJtvNXNnC/JxJ/FWsN+kddpYgfKgEKSrdKaJPJOng+33kBWPZGbC621+aip7Y
         OcBingCodxnyujpQfUJQYdLBlgCqchfOl/ncS4WKIwFbabE6PdxJSF+ZbdcaUMhcR+46
         A6Rw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797639557; x=1798244357;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pabX7IbaxS09xBF9saIaqhNpVNgVJykR9E06xoxOv40=;
        b=WgZe9elplnUFqvQeON5a71ZvHMOBvtQ25YhPvxuBBnJ1wUt+xTeaAnWSBLlX1VDZJz
         rDhQla+2Dgj9dw7g60AzcSTZr0KHTmfh2RyLqrBIVEKe32iaqNz3bB8YBNWCJqSV6vba
         2hHI1gar2RfEhvYPuH4xn2Znhnvw5q/xOVNIqOoSNTFn2z4JJKCjmY8SNLnLN8gaF9/P
         t2f3hy2JvE0GDRwc2diwDBnkaUlPy2N+5tWN1da1Hw2NOpBWrpHjltHcBohpLDxuBd7o
         2qwd+OMBA5Ud1iaOsS05TVL+sGi5UvILrvuW7tQqOlRMiFXnzOFY+6w129aAX/UYB60W
         6yag==
X-Forwarded-Encrypted: i=1; AL+hErGOjddWBno7T7ClgYu9oWrxMccpthMlmesPsbLuFasktC6fLLlaGfR6tt5WE3mpTD9ZCsdRQsY=@lists.infradead.org
X-Gm-Message-State: AB4q+uHaRyAhW1t1nLmz3fx0vpBYtW+Pw8YLse3u+j0wWdzS1xMFqk3e
	CAQYLBFo4scoAt/A5qbMEErOJQLRWwxXSe7+4lFBLt5u+KvFfWhHSIUBz3fw6kWIgQ==
X-Gm-Gg: AZFdTZdN2oUXfnNC54Mdnnr3XRYDwZu00Ok8C0h8cNRzOi4ZXu2Dw2LoN7MYtA0IFI3
	LDF4gN1tFB8iKksvESRXdu75zjC3Q9lKHvtS0QfIDzwfahNyn5VtoyXrt79IRdwI1ink1ioKIyt
	WpQhs6vqOe8GX+xFMQ8me7R3iQpucbyg/r5ok3a41V72eKm2Tj4j8QHKB0R7E4i63R0Ek+4A5m9
	auUJgF2mvdRdkISQmwpOKXNCS/nzGbp6kzIqqUtRO0+1vIpAjjggd+UIkautezknFkeqSmOqkHn
	FnngZw81VxjJ402fJpOuB4rWPjw4ChODNIdxoLj1wSrxt+PsoRfd7FKHsWH6vGnm/3dBdo7vQLv
	XsEt++2q/p4sAzhpWlxNn0niqDBIn2Y65ze01yjE5gMiyeldGcuELvQVFRLd0BKi529E+uT72ul
	XeyLzuKJLGD50N6OJHcOr6qGCUiECaTxf10z0g+VCsUuXJEO93Dqcm6iDGF5ZAIcDsFZib+yVny
	XmKKqFdkxutGo0OpIlOT5EmwIjHyQb16Pl0+NyzoSbs1obc+EGHPQnrYTNNZGU9rJIHrE85ktJt
	aSDSo25zxIVTHpBJQOjWtNDagKNGulmrCtKKxgceBlxT7p2fnLYxNu42clVlUCOEAj4ZxTQdJg6
	OM3r6nDa3UlTFq8BzIaZITGf5nquf3u7GTWhpdlCD/lfuWHTwbLcnXV4Ygh2JnpvwNN9FxzPGAs
	Hui0BSYrYy8/7fkG7osKAHyRHxkOdNdHIR6G76rr3f4mk9Xrx8roSoo5sy8dP7/okxgKlVNKYVo
	tEUAcD4mQvhgT+AzXocXKthcAg13W6a4/YQTuloT9B/yLyNx5ucz6rGJbIPsdquqWAcu2UTOK2d
	4Co3vSE/9ljyDOUB3nVsLJZGTTTYRDP/Lg==
X-Received: by 2002:a05:6402:1954:b0:6bb:bf76:37a0 with SMTP id 4fb4d7f45d1cf-6cb3634b328mr4187557a12.32.1797639556852;
        Fri, 18 Dec 2026 16:19:16 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.146.51])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ce41c21a26sm36730a12.4.2026.12.18.16.19.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 16:19:15 -0800 (PST)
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
Subject: [PATCH wireless-next v4 2/8] wifi: mac80211: use the ampdu argument of ieee80211_calc_expected_tx_airtime()
Date: Sat, 19 Dec 2026 01:19:05 +0100
Message-ID: <20261219001911.4120896-3-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261219001911.4120896-1-julius@bairaktaris.de>
References: <20261219001911.4120896-1-julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_161919_126000_49AC4D6F 
X-CRM114-Status: UNSURE (   9.27  )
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
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Since ieee80211_rate_expected_tx_airtime() was split out,
ieee80211_calc_expected_tx_airtime() passes true to it and ignores its
own ampdu argument. ieee80211_tx_dequeue() passes false for a frame on
the VO queue, which AQL is then charged as part of an A-MPDU: its PHY
overhead is divided by 2 to 64 instead of charged in full.

Pass ampdu on.

Found by an LLM review (Claude) of the airtime code.

Fixes: 094dc1619cb0 ("wifi: mac80211: factor out part of ieee80211_calc_expected_tx_airtime")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v4:
- No change.

v3:
- No change.

v2:
- New.

 net/mac80211/airtime.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/mac80211/airtime.c b/net/mac80211/airtime.c
index 55bc451d4a9de..d3b911fb711af 100644
--- a/net/mac80211/airtime.c
+++ b/net/mac80211/airtime.c
@@ -843,7 +843,7 @@ u32 ieee80211_calc_expected_tx_airtime(struct ieee80211_hw *hw,
 		u32 duration;
 
 		duration = ieee80211_rate_expected_tx_airtime(hw, tx_rate, ri,
-							      band, true, len);
+							      band, ampdu, len);
 		duration /= 1024;
 
 		return max_t(u32, duration, 4);
-- 
2.53.0


