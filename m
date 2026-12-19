Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EA68606A32D
	for <ath11k@archiver.kernel.org>; Sat, 19 Dec 2026 06:02:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=N53T3x4f;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=iPhVqpJZ;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=Oi7YfBNb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=140C5IfAN6o1z7MVExUzETvJfv74duQRuasBZp30CX0=; b=N53T3x4fQnHgXW
	yeYOf5JrlN8Pp/AIeW/gnb+wrxdIos9SHb86qhmrnJJ4nVQIdwcFqetsLTqZB3n4UHLQC1ZYMgaIt
	0yHS8EhaFZKwftO23HyU0ZJg+i2Mi9eVxvqUVcMLv3H8i8iWyJlxzN/EQQkrxe8A2Ei7z+Q0gdLkT
	mgC3OjiGqjLn8CSENcB+y6DFH+XkKe6HmnKLxfwME5e7cFFw75mXMxXr67dhnQNh+2o1OhamKauZH
	ArtllI1zko1tTCi2Qatxj1OhLan0aQUsUmpCGoIxycBpbbV7442IZjcgSGpH4bJOqcd21BilLzRHG
	NpTC3hne+DwRI39nqs5A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xenW9-000000049v2-1NNu;
	Sat, 19 Dec 2026 06:02:06 +0000
Received: from casper.infradead.org ([2001:8b0:10b:1236::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xenUt-000000048hs-1lF0
	for ath11k@bombadil.infradead.org;
	Sat, 19 Dec 2026 06:00:49 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=140C5IfAN6o1z7MVExUzETvJfv74duQRuasBZp30CX0=; b=iPhVqpJZXJnGTL7ne5pIy4FRNN
	uBXoqEQ/S02ENuOXRuv/4akUcBRy4BO9koRNigz+SMGaASWHN2aSQWFLZLOrFyrCj/FOahVTb2Ox8
	/R6DPRyo4NOw3yKKTAjuHZYzQ1Mn336/gAcN6boh86/BUuCBgbnl2Lr3w4tObbJ2wNMov3bxhEkPu
	zTDXbSMjP38j8ENgroYiNH4Xl7xPi1PIQWAJhW25vItA5eOwS0AukuUDY6WXoNTlWmcYujKuCMB4D
	EGr5Tw7NYteq9DOgIwIYm+hghMOBtA9/M0VLOk++onEWvZAt+z0z2u91QIUUbBQmTWD3rPYd7YMON
	XFPx0BSg==;
Received: from mail-ej1-x629.google.com ([2a00:1450:4864:20::629])
	by casper.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xenUg-0000000F782-10vx
	for ath11k@lists.infradead.org;
	Sat, 19 Dec 2026 06:00:45 +0000
Received: by mail-ej1-x629.google.com with SMTP id a640c23a62f3a-c598e30a5a8so118929366b.2
        for <ath11k@lists.infradead.org>; Fri, 18 Dec 2026 22:00:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797660032; x=1798264832; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=140C5IfAN6o1z7MVExUzETvJfv74duQRuasBZp30CX0=;
        b=Oi7YfBNbMe9vJBkbjq3+9XmJZedISj838bWdyJ/xQoxCXXH1mIsCPsmCyy2U2NvtHl
         C4YxaSFgXNss38KBOCHgizVgrANPbqnxHXHto5UF9b+c8PK98DGzCi6OOrA6Agojx3FS
         e6OlCvX3cJySXBWux47kE5bxNgHcNppc8TKaYw6shDnaXSsxuOMO6cwEQ5U6/18eguh4
         EhcHWsIB/DXFFVpnE0RemcWo8jKCBfzxlwh1gykQu2d5rc3HbJ/ZM4gmxA847pYJt1I6
         X68wFR7LrFFl2lwUofl4jnxbHxNONL6eJxKVAo251fiI7Ss4k0HF8JOdm/AnXNh9b3cy
         3P6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797660032; x=1798264832;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=140C5IfAN6o1z7MVExUzETvJfv74duQRuasBZp30CX0=;
        b=NRUYLuIfQP8iBSUivcacg79NYVCyvxqJiVwwY7CPRWdBD7lJwAqy8gn7KtrzYX/GpB
         +Z/ERS5YsvByum1Yvv5RljSyQxxatJqrjH+HbKlwq9C7yXrk7XZI4lIOp9ZQz9n6Uib+
         RO/3fCB0xscoSvfF/XlgDFO9D1g+wjcztYo03KUD5BgiPSE2WO9eXVNe7e/vzO0hg/pv
         HEGi08c1ZOQeLVdgk4krcn/gjHQB3qyyx5Fr7Ys7d7xL7o5wQ4bR8kAMYx8zvK0iQqgp
         orKCnyKGhfY6eTbwOEqxTipL95eu5DBbvaIdFqJcxL3HKiDJukJv+T+DguVnOTdhMZOB
         T6sQ==
X-Gm-Message-State: AB4q+uGnl0LwPNDBGHUGVuyGOKzYet8qnt7cMxk3NmxQLzt5oeJchc33
	4AKxdM/gHefzOwjbdl6C/aL9tkwjjaZPuY+HKJu17pAM4DY4EtV7a46rbz15/e6OLg==
X-Gm-Gg: AZFdTZd02xuXuDFzAeH8JDrywhHwN/xk+Qu682z2X+hbHT7CuMEXgS3unv/RWFkzLoE
	KbBKAupm8DL3JaZovhw8/mQpIeFKr4dbFqv/HyFvknS/y8mlyIF62JQO40Ot6eANst9k19Z5YwY
	X7TNkL3VSreF4FUaYQ+qM7uvVMvXDdBfLEbc5QJLyuhEO8qN3A3sKrzICMNW14eXQq8FfMuDO4P
	7MibBy9gkci00iY3MqFq5ExrOohE7tHwPn6zcHBT7G8XfizB4rrClkbvoeLT/pgBajlngmOjZ6z
	bkn7TyYhsZWp1pZpdP4Sa/YJxCMdBTGhc3CvCClGstWm42KiKePxuwP0igd78W2x1C7p14EjW89
	WLZCwP2K32qpGLQkBwH2lnjqGIuzn5iL4iYnSGdbwwhAGC7hT2eHgr7XXg/7sz6S5QjIEjl9wHG
	iXOuaRt/ml/0ZdQvIZFY43TLaqACklVoseHptKg4PzO77qESz6fTprFh43WU7V5Ff+bI7oRaPYf
	j01oP2Ujnh2FCnrOzuGUr/lkSGw7skTliSGRPmrPfdvKFG7OmnNnvfcEHAiBt/HwSLidBeB/usN
	lfllVdAKTZ4+nOjeF0r8wZJAmnBDHh5gTMmBoTg9ihyMPESqAD/YdAucxeoDGm8b1kr8MQRzFbv
	dgokeuMBiEUaNolNbQv8Aad1EDbYm4tJBTo9ysnKF3gGn5kAtF3EAbzV6aOb+ujU0pbOubD0506
	zp0WLnfpAq4WwZ6Ff/Q6d2sYry4bkPurp/uf6FqYL7pLQW6QxPUAM8FTf6M1idfyujSQh8WJUhg
	CLcse6zmyhe5CDDG+pvj3M7cU8vditDJHRyHOy8mFp+2sWM9LGpGXVnLhweWm50fCPZ4hfgxfa2
	2bbpbAj60ljPVW91J4hrBKY01jj8i8hfNA==
X-Received: by 2002:a17:907:3d8f:b0:c4d:28ba:f221 with SMTP id a640c23a62f3a-c599c710bcamr27913066b.42.1797660032254;
        Fri, 18 Dec 2026 22:00:32 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.146.51])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a43f72dsm19033866b.6.2026.12.18.22.00.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 22:00:31 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Florian Maurer <fmaurer@disroot.org>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>,
	P Praneesh <praneesh.p@oss.qualcomm.com>,
	Kalle Valo <kvalo@kernel.org>,
	Muhammad Usama Anjum <usama.anjum@arm.com>,
	John Crispin <john@phrozen.org>,
	Sriram R <sriram.ramachandran@oss.qualcomm.com>,
	Miaoqing Pan <miaoqing.pan@oss.qualcomm.com>,
	Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
	Rosen Penev <rosenp@gmail.com>,
	Jiale Yao <yaojiale02@163.com>,
	Manikanta Pubbisetty <quic_mpubbise@quicinc.com>,
	Pradeep Kumar Chitrapu <quic_pradeepc@quicinc.com>,
	Sathishkumar Muruganandam <quic_murugana@quicinc.com>,
	Muna Sinada <quic_msinada@quicinc.com>,
	Aaradhana Sahu <aaradhana.sahu@oss.qualcomm.com>,
	Aishwarya R <aishwarya.r@oss.qualcomm.com>,
	Shashidhar Lakkavalli <slakkavalli@datto.com>,
	Carl Huang <quic_cjhuang@quicinc.com>,
	Balamurugan Selvarajan <quic_bselvara@quicinc.com>,
	Ramya Gnanasekar <quic_rgnanase@quicinc.com>,
	Sven Eckelmann <sven@narfation.org>,
	lkp@intel.com,
	Harshitha Prem <harshitha.prem@oss.qualcomm.com>,
	Harsh Kumar Bijlani <harsh.bijlani@oss.qualcomm.com>,
	Ripan Deuri <quic_rdeuri@quicinc.com>,
	Maharaja Kennadyrajan <quic_mkenna@quicinc.com>,
	Jouni Malinen <quic_jouni@quicinc.com>,
	Gaole Zhang <gaole.zhang@oss.qualcomm.com>,
	Govindaraj Saminathan <quic_gsamin@quicinc.com>
Subject: [PATCH ath-next v2 15/15] wifi: ath12k: remove a station even when one of its links fails
Date: Sat, 19 Dec 2026 06:59:56 +0100
Message-ID: <20261219055956.3803827-16-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261219055956.3803827-1-julius@bairaktaris.de>
References: <20261219055956.3803827-1-julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261219_060034_497587_CFA4C621 
X-CRM114-Status: GOOD (  10.39  )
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

mac80211 moves a station down its states whatever the driver returns,
and frees it once drv_sta_state() for NONE to NOTEXIST has returned;
a failure only triggers a warning. ath12k_mac_op_sta_state() returns at
the first link whose ath12k_mac_handle_link_sta_state() fails, so for
NONE to NOTEXIST it skips the remaining links,
ath12k_mac_ml_station_remove() and ath12k_dp_peer_delete().

For an MLO station on a station vdev, ath12k_mac_station_remove()
returns the error of the vdev stop, for example -ESHUTDOWN while the
firmware is being recovered, before any peer is removed. The dp_peer
and its link peers then stay in dp_peers[] with ->sta pointing at the
station that mac80211 frees. The RX path and the TX completion path
pass that pointer to ieee80211_rx_napi() and ieee80211_tx_status_ext(),
and ath12k_mac_dp_peer_cleanup() writes to it through
ath12k_peer_ml_free() at the next hardware restart. For a non-MLO
station whose peer delete fails, the dp_peer stays in the peer hash
with the stale ->sta, and ath12k_dp_peer_create() refuses a later MLO
station with the same address with -EEXIST.

For a change down the list, log a link that fails and go on with the
other links and the removal of the station, and return 0, as ath11k
does. The warnings still say what the firmware failed.

Fixes: 8e6f8bc28603 ("wifi: ath12k: Add MLO station state change handling")
Fixes: ee16dcf573d5 ("wifi: ath12k: Define ath12k_dp_peer structure & APIs for create & delete")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v2: new in v2.

 drivers/net/wireless/ath/ath12k/mac.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/net/wireless/ath/ath12k/mac.c b/drivers/net/wireless/ath/ath12k/mac.c
index ea8c939bdfe15..129b07537e7a6 100644
--- a/drivers/net/wireless/ath/ath12k/mac.c
+++ b/drivers/net/wireless/ath/ath12k/mac.c
@@ -8100,6 +8100,15 @@ int ath12k_mac_op_sta_state(struct ieee80211_hw *hw,
 			ath12k_hw_warn(ah, "unable to move link sta %d of sta %pM from state %d to %d",
 				       link_id, arsta->addr, old_state, new_state);
 
+			/*
+			 * mac80211 moves the station down whatever is
+			 * returned, and frees it after NONE -> NOTEXIST.
+			 * Go on with the other links and the removal of
+			 * the station below; the warning says what failed.
+			 */
+			if (new_state < old_state)
+				continue;
+
 			if (old_state == IEEE80211_STA_NOTEXIST &&
 			    new_state == IEEE80211_STA_NONE)
 				goto free_unassign_link;
-- 
2.53.0


