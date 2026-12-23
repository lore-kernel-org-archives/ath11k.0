Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C998A606A31A
	for <ath11k@archiver.kernel.org>; Wed, 23 Dec 2026 12:27:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=UrP3/U2x;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=f2NWr6XI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=HcR7U+fSbBuSgD6XfzoXNKBDFduk9xCJXhgWmXiSiKo=; b=UrP3/U2xNh7CIa
	u+p1nXGf3h5uu2iRhaZ62MTmDWJGG2v/KwPnS3Swuy+3klMQw72okVDnwtJ0oW6Y0D9B/wLdAT8ht
	9qx5X+HbaW1x2D53GIf3/6QC5TvzLyPN0xpFeyZ1klbYLzhI7JOi926jiqFDzjDCgIZeHBzsYId7O
	mBs46jyjqOck+hkI9m67FV3J9fZIu59+ZKRjFuypLtyWwOU7Yr+Gziabv9G95Mc5LBAAmFZxi220A
	6T5iiUIN9WDv6Khm1kEZCKH14fPRBLsTJ4lBHZbv1RYh474AUjJjTdB8o2pHWfzD/865DdgII/CTP
	SajHjy3GjrzpupBtFWjw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLRM-0000000DE32-0WKG;
	Wed, 23 Dec 2026 12:27:32 +0000
Received: from mail-ej1-x62d.google.com ([2a00:1450:4864:20::62d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLR3-0000000DDZr-0l1n
	for ath11k@lists.infradead.org;
	Wed, 23 Dec 2026 12:27:21 +0000
Received: by mail-ej1-x62d.google.com with SMTP id a640c23a62f3a-c59fa9b695aso126974266b.0
        for <ath11k@lists.infradead.org>; Wed, 23 Dec 2026 04:27:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798028831; x=1798633631; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HcR7U+fSbBuSgD6XfzoXNKBDFduk9xCJXhgWmXiSiKo=;
        b=f2NWr6XIxWw6kW7pEmYIMKen4f0ivrSCCJsTUQ0ppE3lCBspqfvOjbilxsZrqBkIpZ
         3ly/ThxGPVvv3PMYxFP2fYLEkIRnC5FN8CcOrw4jroQNRN5GWU67w3khdbH4YVK5Kzqj
         G0bnCZKSREcg6DojYw594OvTVkLYvZnXlqWcE100e172DcniyOPvkEMzEu+T5TjfZA3S
         ZtfrjgBNDL/ppMEEq3en5CclZnENv0A9acWmuc5rHDlrcvpgUnV3+Eq1GEGuokOq5e00
         CKoLEB4D+QSdfg5wUdnH7HDVkg0AD1eCNno6aK4NXWvA9EZ3WKXR+MzoxMD8MFCxoxcr
         /kAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028831; x=1798633631;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HcR7U+fSbBuSgD6XfzoXNKBDFduk9xCJXhgWmXiSiKo=;
        b=tk3uhisQPr/A/1eTBzEqdG+B6Vwn4lznGp9hlMKe9BB3sLYnUmuxP7wojYeU+UOAQ+
         PIayYCpxOqRRCt/dgYrk3xp3YfYVvAHONNZ2og27YdRPd+SNdpMZzQNcnYt5RoV/rIrF
         ZJFMGm9kepyyTYugJWG6OKdThonxspUch5d0udHaaPQZh7V3wegCRNCOLj97tHiRNxYt
         EGzo1qJHJo35WblQJVoBFh69sAW1wMI/hcrTYXedE9Gt9dLRw56BCgy6W7Xwgn1/kM3D
         iIESRwKGLEM7grfRxCiEY0Y8JItgWrweZgYsdeYq86zxOtRyIfG6zDbjhTZB/zDD2l8U
         L00w==
X-Forwarded-Encrypted: i=1; AL+hErFbWVECEeMFcEjaBy2IXrb4ll7A0S5Td3GtFLoc/VV5+Ape574sVQyUwgL7ReZxYF+NEp+M0CA=@lists.infradead.org
X-Gm-Message-State: AB4q+uHQ/GGpRCrIwrAG+RVx7ZNmRAS+rwx3tfsUG2+pIFOUo/wUk//u
	lSyhYZeWD5uPjq8cnUDzWbRTGNeS26zCcUGLq0UH0/cFtFxS8dugyEL4QvMBG528NA==
X-Gm-Gg: AZFdTZdyUb3aiARJ6Y/1DDmOlOYvbYMzx5jZWdQa4q/CbPVRZKJAIx+WGW+uhNDx3SW
	d1zfMb/cMnRXSZ2wwYNEflS8yGeNeBaZ180NyzpP193bD5EBe+c0lgyaMVMXfQ2s6NMfAIEAAeS
	3CeigBTjFJWNj9qIeWzirMKIJiDMbj5VziIbCrKYKz/0ol9Mk8Z8VdbIfADZORtYgvRmo6fxfio
	/owffgO8Rp/XltW/3ybb0LeM2OI/WPPxWQyZWKe3GSu4uGgaqD06+irqmmsRKNfhxjQkoI/E18q
	ec7++Te42esUwX0rQLDC1ZDADYlCdpugkrJcdSY7uLN9sBpIoSyvDQsD3Fsg0t6KqsePMadpGEv
	QVlWvarJk5Yp0akykO+Jx06a91MttsEuJAJ6rXYf6JSfxJl6z2DNetC/fY+/kIrscf+5A8Pj4aJ
	zHMh7qjnbGrDL95raashfgJHNWrIFEDF6O4W0kS1cqVkv3aCz+u8a9RSgg2O4hv66Zrgcnr2kfX
	3MEuVvbWh4Gi/ipBLlMXWfJQihy9jLwLwanGqO99832f4rGRsnZZftAsBNczhuOLs1q68Y/BVhu
	9WFzSeZa1bMJa9f4G5psolizbMK2q7FJLSk8l69YNX03V0d5i4jmmguD0j6PD1otQgxSKZzJ4YM
	8Lmm4b3Xn44DaJuYAIDOjuJ1E14Akdh3GWrSx4iofaT3efpu6lMbsK/G/SJrJ8vfRd6mTUKF4uY
	L/Q1yqIv8inVhcLbKd1B2+7CkGp5g61j7xbLkwxG5lnHwCr7BH694vE6rIXbfox2sDoyP/v08ao
	ub5dG+VUF9XO6tkXiAFMiZxmO8aMbExfGjZ+ebEtca3x2gxN0fkUcX45wkyYkUvQkQEzopKGDRC
	arverKzgmn2guBBAqcJDQb/wqCkklJGNPg==
X-Received: by 2002:a17:907:9281:b0:c55:677c:aa17 with SMTP id a640c23a62f3a-c59ea80ccddmr366203766b.32.1798028831276;
        Wed, 23 Dec 2026 04:27:11 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5cb4bcsm325925066b.25.2026.12.23.04.27.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:27:10 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Muna Sinada <quic_msinada@quicinc.com>,
	Sven Eckelmann <sven@narfation.org>,
	Sathishkumar Muruganandam <quic_murugana@quicinc.com>,
	Shashidhar Lakkavalli <slakkavalli@datto.com>,
	Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
	Ramya Gnanasekar <quic_rgnanase@quicinc.com>,
	Kalle Valo <kvalo@kernel.org>,
	Dinesh Karthikeyan <quic_dinek@quicinc.com>,
	Manikanta Pubbisetty <quic_mpubbise@quicinc.com>,
	Pradeep Kumar Chitrapu <quic_pradeepc@quicinc.com>,
	Jouni Malinen <quic_jouni@quicinc.com>,
	Venkateswara Naralasetty <quic_vnaralas@quicinc.com>,
	Roopni Devanathan <quic_rdevanat@quicinc.com>,
	Sidhanta Sahu <quic_sidhanta@quicinc.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Sriram R <sriram.ramachandran@oss.qualcomm.com>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Goran Sustek <gsustek@gmail.com>,
	John Crispin <john@phrozen.org>
Subject: [PATCH ath-next RESEND 06/12] wifi: ath11k: reset the HTT stats types above 31
Date: Wed, 23 Dec 2026 13:26:56 +0100
Message-ID: <6c3ef0bdaf20ef3867353067cec9298b64463e77.1798028779.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798028779.git.julius@bairaktaris.de>
References: <cover.1798028779.git.julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_042713_324251_7557D9AF 
X-CRM114-Status: GOOD (  10.26  )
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

htt_stats_reset accepts types 32 and 37, but shifts a 32-bit one by the
type. On arm64 the shift count wraps, so a reset of the PHY counters
(37) clears the pdev error counters (5) instead.

The firmware takes the types from 32 on in the second mask, set it
there. WLAN.HK.2.12-01460 for IPQ8074 keeps the PHY counters even then.

Fixes: ac83b6034cfa ("ath11k: add HTT stats support for new stats")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/debugfs_htt_stats.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath11k/debugfs_htt_stats.c b/drivers/net/wireless/ath/ath11k/debugfs_htt_stats.c
index 018902d7cafcc..1c1a98763537a 100644
--- a/drivers/net/wireless/ath/ath11k/debugfs_htt_stats.c
+++ b/drivers/net/wireless/ath/ath11k/debugfs_htt_stats.c
@@ -4867,7 +4867,11 @@ static ssize_t ath11k_write_htt_stats_reset(struct file *file,
 
 	mutex_lock(&ar->conf_mutex);
 	cfg_params.cfg0 = HTT_STAT_DEFAULT_RESET_START_OFFSET;
-	cfg_params.cfg1 = 1 << (cfg_params.cfg0 + type);
+	/* cfg1 selects types 0 to 31, cfg2 types 32 to 63 */
+	if (type < 32)
+		cfg_params.cfg1 = BIT(type);
+	else
+		cfg_params.cfg2 = BIT(type - 32);
 	ret = ath11k_dp_tx_htt_h2t_ext_stats_req(ar,
 						 ATH11K_DBG_HTT_EXT_STATS_RESET,
 						 &cfg_params,
-- 
2.53.0


