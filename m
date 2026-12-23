Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48487606A68F
	for <ath11k@archiver.kernel.org>; Wed, 23 Dec 2026 12:21:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=EIQhd7JR;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=maEPt0ii;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=TNO5dug3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=evnt03TUjAx1qAVLOvTXO0TRXh+BacTVpf5OzfdAKlI=; b=EIQhd7JRlNy9cI
	SuqmFvI/tt2/uCs0o2Q1ks4iMspgYaIlrfUSFkznvmBc4qRlpqtdo7pdqURAwYMoFr7FyehPj1Cht
	rqAnirE2JrZWmYKC6gZINYmt6ZKbxq2r9uACpYd8ml0FBZGv2WBj+eHNWZL+LwePus1jqo3sz0Xa2
	uWgyoFEKp1zSP2th2pbL9qozWps04hyyAqH0J+G2n9HKrvj4S8VGX3R1IxiCJoi4zCNtwVhluxr1d
	soPxyehL/+hGLB8WIeJz1PjnNmUFT7m23SwKbUQCNJttaP8akAeh+BJq3acsY5/U74PXdUf9xSXvs
	Q7qlrGNKn3RqaieMvOCA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLLo-0000000D9S3-2Fus;
	Wed, 23 Dec 2026 12:21:48 +0000
Received: from casper.infradead.org ([2001:8b0:10b:1236::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLLg-0000000D95L-2I5v
	for ath11k@bombadil.infradead.org;
	Wed, 23 Dec 2026 12:21:40 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=evnt03TUjAx1qAVLOvTXO0TRXh+BacTVpf5OzfdAKlI=; b=maEPt0iiUxGQoiRO+oHOKZvv4v
	V8vkmbwGG2qiYJGAefxzXX/ef/gF2Q3tM4XDQvp72FKEVfYs4FY6I+AbrQTUWuhpmGKHW/GaUn7xD
	+hEqdJkKTLjyBYyjj7gVRxYdmg7r47Zp8y5XfHM+Sx0HHOyRCPZ5adVkrzy2R9cxX1idmFbgP/3nn
	8Zl+yKwkF4AUaQteX4UiyBh3rZUzGZ9pP0bA0ZdsLMbBaox50UpyZ70w02X69jkMXKv755iHZJnuM
	zumop/ZKKpMqt7Jj0EJae4mw3Ip08aTS5VYnD0uxTNaaJ7QuO/Zdfk5T/6WrEiclWeX1n6pGC3EZI
	v3SP9klg==;
Received: from mail-ej1-x630.google.com ([2a00:1450:4864:20::630])
	by casper.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLLc-000000088D5-2AYG
	for ath11k@lists.infradead.org;
	Wed, 23 Dec 2026 12:21:39 +0000
Received: by mail-ej1-x630.google.com with SMTP id a640c23a62f3a-c559930c761so230731366b.2
        for <ath11k@lists.infradead.org>; Wed, 23 Dec 2026 04:21:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798028494; x=1798633294; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=evnt03TUjAx1qAVLOvTXO0TRXh+BacTVpf5OzfdAKlI=;
        b=TNO5dug3gTsC+n/5kbtFCjhVm7moDCjxtbqSDfLfYDlsRBTN/aisbKsNyODr7h44gJ
         dgQfa26pLdG/F5E4wBZf7RqtrYrAMigYw2bwjD+yDPMLC3LDI6AiMfgBJTKCT2VPl3Xu
         JC9tJ8U2nJF5zgNEkUfv1x4ji6GAoBmKTbNTbySj9vFP1X/3900ux1v6xp6A/dmaYElX
         zihCAJEGHU6EzDgTRu3MQGoNd2AQw9+FnthtOI6li9pnV7dv9506XMIOk2KLRW+MCiO2
         vxwHq5a0Ohm4GCS8//sYLZq0u0cxFnOGpDOSYddJO5WT8SDtEhrVnaZSsI7Rqr5Eh5P1
         tsKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028494; x=1798633294;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=evnt03TUjAx1qAVLOvTXO0TRXh+BacTVpf5OzfdAKlI=;
        b=kIs1XrMFykpXFoGgam1At3h36pYkKlxzzZhJrTTk9HRV4gbvseG/fXjsZkvsfabQRd
         afmbKuzTdTKAPpdGn0mGjfR1Xx4Y6UkbiCWwdDA0M3dqWy4hCNagY0Zg3oJb/9OsPGwR
         eVJ1ysD3OZl3Nr6J/zfOzqtEIa4NkGeOFEZzJcMc6htUFESCVYOIktJY7OrGESLMb1tk
         aKrldtO+cfBXXonw86f/mcN2JfEdKn7X1uec7znAOsagby3mO5ySkpOrlzVysxj9uaMO
         4lV3v3fz8Qs6iBodYTgLZfm9kVfaAuq46nCIW0vHH7fGbcVR+TqAQMyEZi49yqXYmqtx
         8BCw==
X-Forwarded-Encrypted: i=1; AL+hErEiFeyWewZVWO4SeL2nj1ANyCrxrP7QQtlcaq9cSdkwtN+VCkfwRpD1l7Z5ZgTKPyR+juisCrs=@lists.infradead.org
X-Gm-Message-State: AB4q+uEH9/B8shbPEINiBFaE92MQDsqSGhWyW0AVIpSxzGteAvBzCoO7
	jSdRFmEz1NhCema/nV1sG6rbERG0nDPFDqwAlONiTyzvzwOSUX1M21upeT/PsNLzkw==
X-Gm-Gg: AZFdTZfDO+kcZXcgUOrhMqb9GmCWN8mMxejBgmqGcPyLMxoeRisHkY+4yR1NA/FZyp+
	VGQIHW2MSndJDVtPH/EZ9LZhkbUYIvKTuvJxQ/++EY0KsWz+YK0o0e0eoibOZnbksNH73TGiFDt
	EI+BfaoMhjbvZU9FzzMMMT4JDz2yLskWtOqgqD6tt94NAwqiPzyAOXMdNVt7r2Hhh5r/DJnEtln
	Yczkvl+pPNDkRLQGhJX9m5S7k+cceuV6lylIP11iw57ZPgfwJ42ZmQ17IrsKP70UwmBOHB/tt8t
	dV0oxhZyZd2UrGmkBoaGXPw9Y14S9Gyl5YKopIfFvWwMojyg6SzX+jgrveM9ixp0ocXsjTW7kHb
	hLrLNEyhn8tJGCS72pevr/HJYNsut46+M1zFf8lR/+9Yf3KLbezzxauPkSOarwxUhSRiC+Up14j
	gJ5+OiI5n4lb4cWWCiHr6rGxW17XXzK6lOonQe+KUwECElVLzfm474Onc72kZ2ZfMsIKIn0hdCR
	huGLuTVvKRukML6mrovSRERTXBaXym4TZa6UBxsWDIDykqISE9aBfTTSUHgPl0ke1N4Zc326NzC
	2KaBGtP6PM38ikqTqS7FoERBjfhyZo5rcGAHRLaaSLG7qmNZFYyKhFbUKxmXs4qYM4cBXpWxcJo
	InIK4fTZ1e4jgGetbWeOAUNxMI6gRAlFYBrb7SgI0y42CKFpB4YGO33GQEjAqAE/l27CI1jx2jJ
	U/fzy5roi8G+M2ohXV3IhAgTasTfjhEWZKPa+IF+PeRdVb+BnFBY4pFgCeMJmNKCb75IqoKd/P/
	GMUYNY1LPv9vzc6tfIOaRSRzehg5qok0H9OaRESYdexzafUmT7mGF1cMrw3wb+BvEfyv9iCMfXC
	E0NxBZ40TW4pNOII/QMGRlO77Ks6LELP5Q==
X-Received: by 2002:a17:907:968c:b0:c59:8e1a:c12f with SMTP id a640c23a62f3a-c59ea8111c1mr383512466b.22.1798028494395;
        Wed, 23 Dec 2026 04:21:34 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5999fa7f9esm318152866b.0.2026.12.23.04.21.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:21:33 -0800 (PST)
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
Subject: [PATCH ath-next 07/11] wifi: ath11k: move the monitor to the new channel on a channel switch
Date: Wed, 23 Dec 2026 13:21:22 +0100
Message-ID: <bce12cef02da41c76c3360f8035cc1549f84f4f3.1798009677.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798009677.git.julius@bairaktaris.de>
References: <cover.1798009677.git.julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_122136_842844_8D029733 
X-CRM114-Status: GOOD (  11.42  )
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

When the channel of a radio changes, ath11k stops the vdev of the monitor
interface and starts it again on the channel of a channel context of
mac80211. The context that replaces another one is listed only after
switch_vif_chanctx() has returned. ath11k finds the old one and starts the
monitor on the old channel.

The firmware then divides its time between the two channels. On IPQ8074 an
AP that went from channel 36 to 44 sent no beacon for 1.3 seconds, and
after that one every 204.8 ms instead of every 102.4 ms.

Start the monitor on the channel the interfaces are switched to.

Tested-on: IPQ8074 hw2.0 AHB WLAN.HK.2.12-01460-QCAHKSWPL_SILICONZ-1

Fixes: 689a5e6fff75 ("ath11k: monitor mode clean up to use separate APIs")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/mac.c | 20 +++++++++++---------
 1 file changed, 11 insertions(+), 9 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/mac.c b/drivers/net/wireless/ath/ath11k/mac.c
index e9b4d58cfffd1..77d4c62dc10b1 100644
--- a/drivers/net/wireless/ath/ath11k/mac.c
+++ b/drivers/net/wireless/ath/ath11k/mac.c
@@ -1158,9 +1158,9 @@ static int ath11k_mac_monitor_vdev_delete(struct ath11k *ar)
 	return ret;
 }
 
-static int ath11k_mac_monitor_start(struct ath11k *ar)
+static int ath11k_mac_monitor_start(struct ath11k *ar,
+				    struct cfg80211_chan_def *chandef)
 {
-	struct cfg80211_chan_def *chandef = NULL;
 	int ret;
 
 	lockdep_assert_held(&ar->conf_mutex);
@@ -1168,9 +1168,10 @@ static int ath11k_mac_monitor_start(struct ath11k *ar)
 	if (test_bit(ATH11K_FLAG_MONITOR_STARTED, &ar->monitor_flags))
 		return 0;
 
-	ieee80211_iter_chan_contexts_atomic(ar->hw,
-					    ath11k_mac_get_any_chandef_iter,
-					    &chandef);
+	if (!chandef)
+		ieee80211_iter_chan_contexts_atomic(ar->hw,
+						    ath11k_mac_get_any_chandef_iter,
+						    &chandef);
 	if (!chandef)
 		return 0;
 
@@ -1319,7 +1320,7 @@ static int ath11k_mac_op_config(struct ieee80211_hw *hw, int radio_idx, u32 chan
 				goto out;
 			}
 
-			ret = ath11k_mac_monitor_start(ar);
+			ret = ath11k_mac_monitor_start(ar, NULL);
 			if (ret) {
 				ath11k_warn(ar->ab, "failed to start monitor: %d",
 					    ret);
@@ -7833,7 +7834,8 @@ ath11k_mac_update_vif_chan(struct ath11k *ar,
 			return;
 		}
 
-		ret = ath11k_mac_monitor_start(ar);
+		/* mac80211 lists the new context only after the switch */
+		ret = ath11k_mac_monitor_start(ar, &vifs[0].new_ctx->def);
 		if (ret) {
 			ath11k_warn(ar->ab, "failed to start monitor during vif channel update: %d",
 				    ret);
@@ -8409,7 +8411,7 @@ ath11k_mac_op_assign_vif_chanctx(struct ieee80211_hw *hw,
 	}
 
 	if (arvif->vdev_type == WMI_VDEV_TYPE_MONITOR) {
-		ret = ath11k_mac_monitor_start(ar);
+		ret = ath11k_mac_monitor_start(ar, NULL);
 		if (ret) {
 			ath11k_warn(ar->ab, "failed to start monitor during vif channel context assignment: %d",
 				    ret);
@@ -8434,7 +8436,7 @@ ath11k_mac_op_assign_vif_chanctx(struct ieee80211_hw *hw,
 
 	if (arvif->vdev_type != WMI_VDEV_TYPE_MONITOR &&
 	    test_bit(ATH11K_FLAG_MONITOR_VDEV_CREATED, &ar->monitor_flags)) {
-		ret = ath11k_mac_monitor_start(ar);
+		ret = ath11k_mac_monitor_start(ar, NULL);
 		if (ret) {
 			ath11k_warn(ar->ab, "failed to start monitor during vif channel context assignment: %d",
 				    ret);
-- 
2.53.0


