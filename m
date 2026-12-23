Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F3EA606A31A
	for <ath11k@archiver.kernel.org>; Wed, 23 Dec 2026 12:27:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lGhLzHXg;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=dt5PvLD0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=hzu6ffbw2Z8ivhAZZOAqJAIXf+jUq2yT6YkIkxS9ugI=; b=lGhLzHXga2Nz+r
	TNbDryyN1+EwbZfXFkmsAGEzcjo9BrLmItylKpTMEG2OqeZ3of9yItnQf9kgDOt2aOkX2ILZiLOme
	eP17uquCeS1liI7bribY8xrM5OXv+2VZAiF2XbclC3h9FB7o7IiCXnNOONt0a7zDrfIJKUjAjy4K4
	X4MP8zsQHDo+jxBTvhrQne/OEdSG3lx3jKKV5xIUvys27W6xiSZaT4jri2MXaclg7IBwvEGGoKtek
	K697iWma+tV/W5mtJpp9btutjfLlCZteqYdGdiYTRDcyUphQygJR9g12KxdMFFlCm60rrVrmThXSj
	wDpIjvEqCrp9WsCGcdkA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLRl-0000000DExq-2QJS;
	Wed, 23 Dec 2026 12:27:57 +0000
Received: from mail-ed1-f45.google.com ([209.85.208.45])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLRL-0000000DDxS-0Fmr
	for ath11k@lists.infradead.org;
	Wed, 23 Dec 2026 12:27:40 +0000
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6b894a5ce3dso2022949a12.2
        for <ath11k@lists.infradead.org>; Wed, 23 Dec 2026 04:27:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798028847; x=1798633647; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hzu6ffbw2Z8ivhAZZOAqJAIXf+jUq2yT6YkIkxS9ugI=;
        b=dt5PvLD0+tKzvpkNuMdi8GAfkGE5JPp7c9svhU8TY8rlRVu7MGmBk1VfoC2fu1ZSoq
         iJM350WhXHYxFAxGyfZqKfMylUbU1ykX6s74DMpDCVdpjZPGqsvFidYvSXVtn3wOR3tl
         GoMqMDcWM1J7NNE/vztt6xYsjEdWRPuzYG0oWGwbaGu8xTdYsmcrXkTsaVKsVPiBgaPX
         HfRju2JfcDfnMpX7nxGuAsybskI/nRcSYyARxVuqOUY2X2kgk3smHKJSegZ+HSGc03uD
         5UL3mEI7dh08C/X/WpZQaM1JiRg0oKwzBKz+jqBzD5A2ueJytwM3LzeElC9dnDncMvNT
         qoxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028847; x=1798633647;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hzu6ffbw2Z8ivhAZZOAqJAIXf+jUq2yT6YkIkxS9ugI=;
        b=nowvQE5ofkfeXWAWEJry8x7wgX6VO63jDDcxCuwhUPs5KK6a+PIPX8rmJbfKuWAbDh
         pG5yen3OUcukzskOWmZL2SCvomcEDFwukiQAJpBDp9TdUzNqUfqW9flfzIZMEfQ1HWe3
         YnSWb47mNn3SDmPW+r4BBv7bJaQff+ouMjDYKoBr/oaWu/7GpfXp9sjwEn7UwhEofTrV
         qVoLXr3ufPqRYZqYyX6xylY7GEdgJhxVSLFgYpJ8n1JO0hi+2EiL7LILcf5NICUffXvP
         ylBOmkUPIUoBhsAb4rtDRfOIKto6WI/RwGgU62YAl1lS57mmtuBRy9iTpExhbW7r/Cqa
         SC4Q==
X-Forwarded-Encrypted: i=1; AL+hErG65zaX7hv75FydhU8VdWaCo4EyRMNcDrEkuKe2rEqFZtttvnUiJQ5ceuadgYX0EOCtl+gr0O4=@lists.infradead.org
X-Gm-Message-State: AB4q+uGilKFafxEA3+8qCOw0fKYBlbsvuBve0NhQ+1EHmXm1KFcxE/3x
	yphFgdWTsnwulVIOUTebqmI5zofxmS8f4fuIkgy89m0c/4i/CMgTKKGSsFbxHdcjqSm1pE8UsFu
	boMP4P3MO
X-Gm-Gg: AZFdTZdW7KZoXRDM3IcqOEyHRZIk/TKl7GjWyLvyxrkpQIW1cpVa0ZGh04mnTqKwWBS
	LBJ3dm8mtQPdHsMKPehO8VvDNIwIngoPyKNn4KMKJN2AQLz4tCKPd1UMsmxG+HAG4GieIJPmTqA
	a3Xykcabtjpw4HLnjlODVRIJSEEsat2I8F4vV40eY997PMs7lOgt4tj2IXKXep5faTCVV3elFei
	/l4xe60KW5QWntedB1DKMfqjDT1XMrUBi2T5O71ArZYrop0GQ0pcvRciZmrHyrIUjAn4w2hCBDl
	E4gwXstZE2niP1GwBkVMuoJBkm7VrFAmVj1riWFjkJ8ylzKKg3/Lb+BPW69/Qnz5vT0a1Y3GCAW
	TNHngVPyBB+CGkzSZit6tVjDRUWlZFkmmlNcxyia3l0I32YzA+tvCzcpjB/lNYbkRLUg3CMkDwf
	hv03PLeGlNg7I+t5rGko+tM2F4RmbZvtOkI3AAIxbtiCplYFVy7ofDIcCu2Xya67etmeHRStjLo
	5wh9qkEsiS6/vJIY82uAmz5eiKYVflKDnc51J+gbzdnnznWqBdDY6PJkPMndE/wqsRFEsJpvQuJ
	Mf9TojdSKyiA1F16me9qaDscdLajXS6KJ6SffZv+59V3WHpqx7BwbSooCCRg60jHV4cYWLJUsRR
	BHwhoD7ZXQiGK70i1yOnlesbrLqhfCcrMV/wKtsZj/chgXW7yBmhtcJiX/LBkjlqKp+Uvv55Cjn
	Lgm21atX71m/sGXmF+wi1xonDM4/COeVrsF663bQ88quyjzmV2md1Us4O/hHAHOVJLqZoSfxjJH
	fJjHXYDTpm9T9W6zcIDZrvSVN6yHKbSLx0t6FNL7CL+tvt5iucOSMyqjDAHtiQRlpmzG2zPzW9E
	Mz6cQ3+6YCTVl5jbQHVFpenxr2OrQQrqeg==
X-Received: by 2002:a05:6402:1d48:b0:6bb:6a9:b1b7 with SMTP id 4fb4d7f45d1cf-6d2fce4b3camr3433043a12.6.1798028512147;
        Wed, 23 Dec 2026 04:21:52 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6cf94c8ecbesm3016221a12.30.2026.12.23.04.21.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:21:50 -0800 (PST)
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
Subject: [PATCH ath-next 6/6] wifi: ath11k: do not advertise broadcast TWT in AP mode
Date: Wed, 23 Dec 2026 13:21:38 +0100
Message-ID: <8ecbd69728f65feb928fc2434392d2edaddc740d.1798010039.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798010039.git.julius@bairaktaris.de>
References: <cover.1798010039.git.julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_042731_241321_8BD1DF14 
X-CRM114-Status: UNSURE (   9.16  )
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

The firmware sets Broadcast TWT Support in the HE MAC capabilities, and
ath11k copies it into the capabilities of the AP interface. hostapd puts
them into beacons and association responses, so stations are told that
they can join broadcast TWT schedules.

ath11k never enables broadcast TWT in the TWT enable command, and it has
no code to announce a schedule. On IPQ8074, the firmware also refuses a
broadcast dialog when the command enables it. Clear the bit for AP
interfaces, as ath12k does since commit cfe8af4b5626 ("wifi: ath12k:
Disable broadcast TWT feature in HE MAC capabilities"). Individual TWT
is not affected.

Tested-on: IPQ8074 hw2.0 AHB WLAN.HK.2.12-01460-QCAHKSWPL_SILICONZ-1

Fixes: 9f056ed8ee01 ("ath11k: add HE support")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/mac.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/net/wireless/ath/ath11k/mac.c b/drivers/net/wireless/ath/ath11k/mac.c
index f254b9b3086cf..30ba5f7130425 100644
--- a/drivers/net/wireless/ath/ath11k/mac.c
+++ b/drivers/net/wireless/ath/ath11k/mac.c
@@ -6009,6 +6009,8 @@ static int ath11k_mac_copy_he_cap(struct ath11k *ar,
 
 		switch (i) {
 		case NL80211_IFTYPE_AP:
+			he_cap_elem->mac_cap_info[2] &=
+				~IEEE80211_HE_MAC_CAP2_BCAST_TWT;
 			he_cap_elem->phy_cap_info[3] &=
 				~IEEE80211_HE_PHY_CAP3_DCM_MAX_CONST_TX_MASK;
 			he_cap_elem->phy_cap_info[9] |=
-- 
2.53.0


