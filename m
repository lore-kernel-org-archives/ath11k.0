Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68F1F60A2612
	for <ath11k@archiver.kernel.org>; Wed, 23 Dec 2026 12:21:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FKpEN/J3;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=nKJ28y20;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=JJd+lyFk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=thB1B+cHNFfPS7WUvjI+Xlfp3kxi976RCFahDB7jhpI=; b=FKpEN/J37SFTOI
	5DBnS5tMLPjNcmPsRwCoIFZFxKXOgS2SxfzX9tMfRltmrILyQQ3vwJLM/3e8MCe6+bdmMNIS+2JN/
	Pl2ACwkzIMLrWHzg+DagfnG3lM9jBWd0kzmsJ657Skc3OAHSHFtJtcV6r4QZrEnVui17MUqoe7aZc
	mhwy8351MVSsU+2CS7sTnGt+lHdvUZTXdF9+aIY79NGO2+f8B2MmOjFQCdsJEdPsv6Pi6bDskkKZB
	OUHUdeuQ5YvMMq32uRzCxw1ItaXvG0OnPiX0aAL6UiDZLSv9j3NKmVd7YNQ2XdwFsvl2xjNAt4prt
	4aNo20gmRDTrV+I2Z+XA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLLp-0000000D9VO-2i5p;
	Wed, 23 Dec 2026 12:21:49 +0000
Received: from casper.infradead.org ([2001:8b0:10b:1236::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLLi-0000000D9BI-3E8f
	for ath11k@bombadil.infradead.org;
	Wed, 23 Dec 2026 12:21:43 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=thB1B+cHNFfPS7WUvjI+Xlfp3kxi976RCFahDB7jhpI=; b=nKJ28y20RSDfvtwkHWqUDq3r9Z
	gHkWg52CkXxFuSFk/vH4MxNAFI7CuhTnphMUawWGdW77MOmB0BYRsiy3zBCHT9dG0tgv7Oq2RuwqJ
	Ns084bHAcEeKWfDiobexc9sCqVGeaMh4YFaeLqBktVetV1+r9fnjsxkEXsmyEepy8PoeTCur9st+v
	2jbAoDuJ2jJzpfmeR0RlcaX0VOLQwxIOgHFRYqkIPUE7f8xbuaxVTmRh1WhkMtj2mFxBatp/AaRGd
	ksUzRIapCWFut7joRWPwyM5M4OMyEcbkFa6stFe9CxwTqstzt718RrFWKKhezO9v9YoRzDCfI2vHx
	UcwMb6aQ==;
Received: from mail-ej1-x635.google.com ([2a00:1450:4864:20::635])
	by casper.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLLc-000000088Dw-49i6
	for ath11k@lists.infradead.org;
	Wed, 23 Dec 2026 12:21:41 +0000
Received: by mail-ej1-x635.google.com with SMTP id a640c23a62f3a-c4d28f75d62so276555466b.0
        for <ath11k@lists.infradead.org>; Wed, 23 Dec 2026 04:21:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798028495; x=1798633295; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=thB1B+cHNFfPS7WUvjI+Xlfp3kxi976RCFahDB7jhpI=;
        b=JJd+lyFkKlBDUqZeeenmbkQC3rQJlP2cFq+lheHxBdZCK2DUn7E9yPLHZNvxBK7GQU
         ykOFwF3uXPFU18WUWEK6M1mdT/7uf+QBs93vO5XHI4YXeXi6o06nd6KvqV7ogYpjRNjE
         2XYE/xGtMpoen6EOGV8nEbM+nHiStTfNvnFd4DDvGcMGeb3lm1HpSu14P0JtjcmCJ30h
         wxuGSONzPgsZpUjBLUGR3Z3z+agaCP3GH9pYNZ4PE8efjIIKmJRRfF+xAOHELhoOWjzC
         SA5OWtW+3DOLjIwJIvdST+PAqYD5Toaoin4LL4JNyNkkYBzVNGfSpfSi6Hs/fkesPyg7
         FHbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028495; x=1798633295;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=thB1B+cHNFfPS7WUvjI+Xlfp3kxi976RCFahDB7jhpI=;
        b=xG9vqFkdfISAuHTra2WDwyYLIJe90P7OSDzNw6x6MLm4piXx2/KRHyeJuh88HS8dOk
         v4TNEMv4NEIRYyqp4SE/nSgNTdG/TrFWb1Tr4GracctPLDzLwmdmQ+JVs0r01iYGjXis
         p54FkC7D9rPemeU/3FarRte9JSJG7wggrnUj0cqZekoQgxEaItHYR/QDd1etVeYHSf+H
         VaN7HADY6h4iL5swxLpr4uv7btEB/X1S5kKG4HW51J2Ea35bzRD4p8fSYWee/Ag4wrr1
         37Vj0FpOt7dHqymOlIO4DyPmcqFPn+9p6vJ8ZYshwqp8WP2u9Hgi+k4iiySZR1TlyzNU
         XMhw==
X-Forwarded-Encrypted: i=1; AL+hErGkwZPLh/oiqdef6E23eAEgjVdfwjPQAwFEe+BLjz3ZhNUIUkbtCTD44PXEseJW1Ee2bdNF264=@lists.infradead.org
X-Gm-Message-State: AB4q+uHEpiWIgn0ttOT7BvyMZndi8FtOz0f5+JJa99ZvNUNVhBMidx/L
	oH0TMD0SLMyfB6DrTNGALtSXMzN2Hk3MhYt5bxetNRqrsdM94fDoSx+AnThqmOL4ng==
X-Gm-Gg: AZFdTZdyiAonCMw29o6i+zIVBGTyhCBQQv75K3nkEsxlVxSiL29COF+/dJpSU96lnFZ
	pN3MQhQMURUl9jHCxmPbPzDDSnJQMGp0afZpyBGPctVF/R1CM9hlxpzHP0uMm8FEU06z2dBGHNS
	H1SuQveddYhx4ffVysFpXVvuF4fmKpZIHg6bmy79NozYwF6C3XIaX+yFOlu/L9jSP3nEpeNZNIc
	RQ+0w4OtMjeCIBYC8EIPLLtPsP0GoDl7a3bFG6DiwSjSZzYDhzkRLElUP0zV7pJ+sRK3gnTSuVv
	/Lq2Iz1bSjGXBVuKwsNN/V3NgsoaXDoYM9Lx7iXs4LMivNOljGRTnieLvvXSLGFWKGF378yBEVQ
	nxE1FL9NWwyEUfhEIwrJSeQYvqQ/oQv3+AP6rbD3MQPpbzvBqwEzh2UNgRJ4LiA64E3u9uPZows
	K/BRkxCDX1NYJmyQHB9lViAddctqbR0G9W6wI3Ksy7NC9+up6C/TzK6fjTjud9Ol+Jkn/U6xU/w
	rhJJjI5PnNanvxon9pcjnbk9pzgzyQEFDIVqidn5J0/olnhRZYHb/Z4lR3a3AlPHTrk5BXEbc6K
	1NDBwoOX8Oamxe5OHsg6rnwlJEKw4o9wh3lMxgQFyBAbUhHexbnRm8h5/V5v67j9BlkcXYL4Q9c
	FRzyLMWPpOyCAC+OxXVHZe0Dui4ZFeMWG15mfAlUI/YuiWpuV3Mbm+1x92JBFRHAEn3i5ZEAbdK
	PJjc726LTPlnqiEorGnWvhBQaxXI7HlU5TKr1pqF7L5ZH/7zmRCxh6xIbY5ZkBcuQxIGeXGcrcK
	F+75xFS/mdiKNGacIxDr9mCEQy4C6tZkkngm77waiojl0Sxqt94yPHEWvL670jn8DGRX5H2C3Ac
	60B48bmL4byp4zJlISbmSf7te9avHJaM6w==
X-Received: by 2002:a17:907:3e0b:b0:c55:8fff:b92b with SMTP id a640c23a62f3a-c59ea82e4e1mr373482566b.37.1798028495332;
        Wed, 23 Dec 2026 04:21:35 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5999fa7f9esm318152866b.0.2026.12.23.04.21.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:21:34 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Kalle Valo <kvalo@kernel.org>,
	Manikanta Pubbisetty <quic_mpubbise@quicinc.com>,
	Carl Huang <quic_cjhuang@quicinc.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Kang Yang <kang.yang@oss.qualcomm.com>,
	Aloka Dixit <quic_alokad@quicinc.com>,
	Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
	P Praneesh <praneesh.p@oss.qualcomm.com>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	John Crispin <john@phrozen.org>,
	Sriram R <sriram.ramachandran@oss.qualcomm.com>
Subject: [PATCH ath-next 08/11] wifi: ath12k: move the monitor to the new channel on a channel switch
Date: Wed, 23 Dec 2026 13:21:23 +0100
Message-ID: <613490b3e565d0cd6239fd251a54347083f5fd2e.1798009677.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798009677.git.julius@bairaktaris.de>
References: <cover.1798009677.git.julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_122137_051966_3C656887 
X-CRM114-Status: GOOD (  12.64  )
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

When the channel of a radio changes, ath12k stops the vdev of the monitor
interface and starts it again on the channel of a channel context of
mac80211. The context that replaces another one is listed only after
switch_vif_chanctx() has returned. ath12k finds the old one and starts the
monitor on the old channel.

ath11k has the same code. There the firmware divides its time between the
two channels, and an AP sends only every second beacon.

Start the monitor on the channel the interfaces are switched to.

Fixes: d889913205cf ("wifi: ath12k: driver for Qualcomm Wi-Fi 7 devices")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath12k/mac.c | 29 ++++++++++++++++-----------
 1 file changed, 17 insertions(+), 12 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/mac.c b/drivers/net/wireless/ath/ath12k/mac.c
index 429925b6270d8..92f54e5078dc0 100644
--- a/drivers/net/wireless/ath/ath12k/mac.c
+++ b/drivers/net/wireless/ath/ath12k/mac.c
@@ -1454,7 +1454,8 @@ static int ath12k_mac_monitor_vdev_delete(struct ath12k *ar)
 	return ret;
 }
 
-static int ath12k_mac_monitor_start(struct ath12k *ar)
+static int ath12k_mac_monitor_start(struct ath12k *ar,
+				    struct cfg80211_chan_def *chandef)
 {
 	struct ath12k_mac_get_any_chanctx_conf_arg arg;
 	int ret;
@@ -1464,16 +1465,19 @@ static int ath12k_mac_monitor_start(struct ath12k *ar)
 	if (ar->monitor_started)
 		return 0;
 
-	arg.ar = ar;
-	arg.chanctx_conf = NULL;
-	ieee80211_iter_chan_contexts_atomic(ath12k_ar_to_hw(ar),
-					    ath12k_mac_get_any_chanctx_conf_iter,
-					    &arg);
-	if (!arg.chanctx_conf)
-		return 0;
+	if (!chandef) {
+		arg.ar = ar;
+		arg.chanctx_conf = NULL;
+		ieee80211_iter_chan_contexts_atomic(ath12k_ar_to_hw(ar),
+						    ath12k_mac_get_any_chanctx_conf_iter,
+						    &arg);
+		if (!arg.chanctx_conf)
+			return 0;
+
+		chandef = &arg.chanctx_conf->def;
+	}
 
-	ret = ath12k_mac_monitor_vdev_start(ar, ar->monitor_vdev_id,
-					    &arg.chanctx_conf->def);
+	ret = ath12k_mac_monitor_vdev_start(ar, ar->monitor_vdev_id, chandef);
 	if (ret) {
 		ath12k_warn(ar->ab, "failed to start monitor vdev: %d\n", ret);
 		return ret;
@@ -11990,8 +11994,9 @@ ath12k_mac_update_vif_chan(struct ath12k *ar,
 
 	/* Restart the internal monitor vdev on new channel */
 	if (!monitor_vif && ar->monitor_vdev_created) {
+		/* mac80211 lists the new context only after the switch */
 		if (!ath12k_mac_monitor_stop(ar))
-			ath12k_mac_monitor_start(ar);
+			ath12k_mac_monitor_start(ar, &vifs[0].new_ctx->def);
 	}
 
 	incumbent = &ar->incumbent_signal_interference;
@@ -12595,7 +12600,7 @@ ath12k_mac_op_assign_vif_chanctx(struct ieee80211_hw *hw,
 	}
 
 	if (ahvif->vdev_type == WMI_VDEV_TYPE_MONITOR) {
-		ret = ath12k_mac_monitor_start(ar);
+		ret = ath12k_mac_monitor_start(ar, NULL);
 		if (ret) {
 			ath12k_mac_monitor_vdev_delete(ar);
 			goto out;
-- 
2.53.0


