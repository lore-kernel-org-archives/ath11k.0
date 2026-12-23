Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C056A606A31F
	for <ath11k@archiver.kernel.org>; Wed, 23 Dec 2026 12:26:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KyHloDFO;
	dkim=pass (2048-bit key, unprotected) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=HtDUHZY/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=fjPP9nDKt0jb/71TahXQDaOxXYV9fTbSyUqw6alZly0=; b=KyHloDFOtfklzK
	h1D1uYCVqD0iJu0/VBOH9HgOeja5mD+iHwX6NdJUx0bzbBPxuah4o9++tID0dydta3gOR2X2xNfpv
	7NcUrKDbPCtoOOZBxZp28UapUlY0j4hGsn6On0bcyu8/rpT/RW76gSD8i3tsdzmxKFzq/MlfQAmdj
	a4TWvTRM+ycKT/49p/sI9e2CpSHefMGv3at3W5akrD5E+ejvB+ktrA7QaJoAh4YO+mp5WY5+acKXG
	lnGgTdRozQkGW+cq71zQ4Z6jd/pInE/+6sFDceZzas7HwSFWHVIvXmeBzyHcSyNq7GrVpk0g/KEiU
	NOktWifXyc5zHWGjBPfQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLQo-0000000DDQD-0nhT;
	Wed, 23 Dec 2026 12:26:58 +0000
Received: from mail-ed1-x52a.google.com ([2a00:1450:4864:20::52a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLQl-0000000DDPb-0unP
	for ath11k@lists.infradead.org;
	Wed, 23 Dec 2026 12:26:56 +0000
Received: by mail-ed1-x52a.google.com with SMTP id 4fb4d7f45d1cf-6b547d6c07bso2066467a12.1
        for <ath11k@lists.infradead.org>; Wed, 23 Dec 2026 04:26:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798028813; x=1798633613; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fjPP9nDKt0jb/71TahXQDaOxXYV9fTbSyUqw6alZly0=;
        b=HtDUHZY/juA8XV25QJGJgJMEeY8DslK9RnrmP7/VmkPNrZdtmg7LPBN+bpTwRUWCgu
         lRqeA03d16M4BmZt/qogs/1cDT8pLjRZntgaFZxqaJuh8uTP4Zvz9gMj4QYHle2Ojwlt
         gW3105rf9+gK3966axZmc6ZvJdxGKa3zeb1+WQj2GDegI0JsPP9rh/lQfreB+mQuyXU/
         WnT1wTG+ARtkXrZUs5yhCz/6Y/i0K9n2IzX3NY72b1/VSJQyVMn+7pHB9gIETkUhGCtC
         t3uUde/MOE79o8PWCLLyoAXqTr4SNWUkkH6mVKYAs5Nic+yKD1vekXsfWw+Ipy5V6b+C
         Lseg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028813; x=1798633613;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fjPP9nDKt0jb/71TahXQDaOxXYV9fTbSyUqw6alZly0=;
        b=nxJjSaB50KQzf8D2wUFVAoZlunaiOuViFgwWcTMS4gHkpLzcM5UpoAlPx6yv2qv2LT
         lcIn/bkLHJHp0MqFBfjYoD5Z+iFe6G6zjEPbN34PasuhPShnIhw1erJ5XVPKE/i4Noku
         JI+u0+AMkNNkcil2KEShF0vo7KyKkQfrr+vXq4LZH7MgkIh7KDRSoQqWtN9WK1/YPCeT
         oKYea2uNBargVw2UMOVSTIeie8Sf+SfYw18actnfZKn0OVVDTMUgFWUsGUkP8aShcax/
         NO1EV26TPwQVXoXw4xhckktxV8Mv85V+4Ps0otBj43eFiK5mN3CFnEowpYtVxoIRhGy3
         e9Ug==
X-Forwarded-Encrypted: i=1; AL+hErF60DChI3CImyy9Qbj+F1JRad7B7uwdNUKFNR6j5tKgbgmSiYtBQk6WA3z8n3j8sa2NR1NitPA=@lists.infradead.org
X-Gm-Message-State: AB4q+uFwx2iU/894BKCYz/6DpD2VVzmjKoioJbTwAJf//Q5Z43BA4USQ
	pTWrzn7qI7FaKsWrOzx7paXPs2VGwwebULB3HVIJBFJFc53cqjL3EzogfT3uExv1CyZLJHlcQFY
	QUTbwCpi2
X-Gm-Gg: AZFdTZehEREdOTWH1GLHx2GhrS68P+tAhhX8jKMePRolzn9QMxE3nG6ywsFK5eZlggD
	DVsHCKlmGDB5nMHcMyVrA/c3hWeIgB5SAg0n1vxu0RIsolaqd9/uh5YtT7FHC44KANupux2Rh28
	OitLQdXXtGqgUSRvZmpImGV4mC2uiMXf1/cuT+IwCulS9G1lh2otUjDfHfS6EHdyTstpweBZANj
	pbWh+kMBFCfMsyDw4wBakJDlN7zSrERAUWuJRtDrGU71mRUEEWbM8mbCNI4Mfc9ivWxIssLkIkD
	Fdjh57uAP9jUAPNip9LU65q2LOXR2qeXZkT31JkSTvtSbyTgt6Jp+oF/0n4Qe7hjnLiPO7UrO72
	k3tK4bM4tv9WpAnVRyswzhChJoh9f/c8nZueJs552EPZGqvZ04aeaBqEi5MMf5+2Su4vndDYznX
	qVE8JF7SwA5rKQO/+AEuv7VPQbtvWnAlw8oOWY7Sm0YpvypiozzjEqcGbVHCVaIt+No7SzJ77LV
	qAxkJ7yrktrW2HHNa+qrWmb4G9J8QbuxjxTggJHGXuAoh2Ip+aKKL1oozC3IjViMBGt4AMLNaFd
	eOE5RUhyPOcJOXfniLA0hFQQ71niOFZJBQ4uBooz0Tuwm+tmE+zkz6c4awG3cptssRTXLq4AX4g
	Wy3ACGoxZ24Wujb841aOnyaYwfJQpR5aegYK0qJ3bfi/DFfyGVRXTw+fMchRPml31/Tm7pR1B+P
	iVmP6S5eDvuijykj+LvTXqlAgPBWoAs6Epn4oP7WbPCbn6WrbL3LsRe1B6ehe9aDM0bJg6Yt3x2
	DCf8mjbaNhRymNb6c20UFroKmFc0mmVtvr4wOh6/1ONSfgp3xPOG92+k/FLLplRSuj/VUaNVcL/
	tBdPfGiicfCHJ49410DNR4/4abb1/eP0Og==
X-Received: by 2002:a05:6402:5111:b0:6c4:998c:5281 with SMTP id 4fb4d7f45d1cf-6d2fed38241mr3501928a12.7.1798028505054;
        Wed, 23 Dec 2026 04:21:45 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6cf94c8ecbesm3016221a12.30.2026.12.23.04.21.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:21:43 -0800 (PST)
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
Subject: [PATCH ath-next 3/6] wifi: ath11k: keep the maximum A-MPDU length of mesh interfaces
Date: Wed, 23 Dec 2026 13:21:35 +0100
Message-ID: <c0ac504ff3f204965fafc1b7ea5ccb21d0011312.1798010039.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798010039.git.julius@bairaktaris.de>
References: <cover.1798010039.git.julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_042655_284569_A63CB7F2 
X-CRM114-Status: UNSURE (   8.43  )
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
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ath11k_mac_filter_he_cap_mesh() clears two capabilities of the third HE
MAC capabilities octet in the fourth octet as well. There 0x10,
Broadcast TWT Support, is the upper bit of the Maximum A-MPDU Length
Exponent Extension. A radio that supports an extension of 3 announces 1
on a mesh interface, and the peers limit their A-MPDUs to a quarter of
the length.

Clear only the capability of the fourth octet. 0x40, MU Cascading in the
third octet, is Flexible TWT Schedule Support in the fourth, which stays
cleared.

Fixes: 13591a1c3899 ("ath11k: register HE mesh capabilities")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/mac.c | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/mac.c b/drivers/net/wireless/ath/ath11k/mac.c
index 3ce0dcf90543b..f254b9b3086cf 100644
--- a/drivers/net/wireless/ath/ath11k/mac.c
+++ b/drivers/net/wireless/ath/ath11k/mac.c
@@ -5849,9 +5849,7 @@ ath11k_mac_filter_he_cap_mesh(struct ieee80211_he_cap_elem *he_cap_elem)
 	    IEEE80211_HE_MAC_CAP2_MU_CASCADING;
 	he_cap_elem->mac_cap_info[2] &= ~m;
 
-	m = IEEE80211_HE_MAC_CAP3_FLEX_TWT_SCHED |
-	    IEEE80211_HE_MAC_CAP2_BCAST_TWT |
-	    IEEE80211_HE_MAC_CAP2_MU_CASCADING;
+	m = IEEE80211_HE_MAC_CAP3_FLEX_TWT_SCHED;
 	he_cap_elem->mac_cap_info[3] &= ~m;
 
 	m = IEEE80211_HE_MAC_CAP4_BSRP_BQRP_A_MPDU_AGG |
-- 
2.53.0


