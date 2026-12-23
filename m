Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A3BF606A31A
	for <ath11k@archiver.kernel.org>; Wed, 23 Dec 2026 06:44:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Lq5Z1OXY;
	dkim=pass (2048-bit key, unprotected) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=zj3m3xxK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=V1egITRx0tPdIGUO7IKi/WXHFYn+WOiXMlWjfRdG1a4=; b=Lq5Z1OXYbgCRiI
	G2rlC3+osSU6DFNZUbtNH0utVDSbHEowkfrUkocxNZZxyJnlPU4Rw2pogUwu+MMTryrI1HmKJ9SqO
	lTG3EtKT9lsW0qmGtUZgi59gBfF9tkQiURwXPdyAAzXYURnWMcUJZpyeXISq9aV44KTdsgZhLc1R5
	Ju0tDbfgipeihuq8Zyr8EaiJVresb5Hfpp9HqdxciOFnCYH8JR35LiUBDtANVTB/E7AMKx5fFOsOl
	mkqx9kR2oV7y5cH45IOIRzMyNjZPMe0OOZIGEcqce/P75JgbGh/k9x5QcLyz4IXAJH6GHe3nXeJhf
	L4LIvWyRRIezMA9ArVmg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgG4v-0000000Cctj-3bE0;
	Wed, 23 Dec 2026 06:44:01 +0000
Received: from mail-lj1-x229.google.com ([2a00:1450:4864:20::229])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgG4r-0000000Ccsg-2txK
	for ath11k@lists.infradead.org;
	Wed, 23 Dec 2026 06:43:59 +0000
Received: by mail-lj1-x229.google.com with SMTP id 38308e7fff4ca-3bc37829faeso14008911fa.3
        for <ath11k@lists.infradead.org>; Tue, 22 Dec 2026 22:43:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798008235; x=1798613035; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=V1egITRx0tPdIGUO7IKi/WXHFYn+WOiXMlWjfRdG1a4=;
        b=zj3m3xxKdjuQH9A2/1UU4KujZYsUO9nfFdDZ9YIZ/3aj46jnf3ucik02EjJ6qZuXlo
         e19A8NxTIJq6scqonInWFogQIFEqav/bAWZacdVxRkHShyA8OULCL8AhyoKcQiX94Rdo
         Muzgbtkqnfv27moCXFNOvOOaXIY5XIkkBQjC3w7FpcfhQ4+YkRlArxT7RG+ObCj8XVFI
         VwSloEboHQNk5TofPnHJST2w+fEVHKOA0f7gKNS3W01xqHIkAd1XpAIZyTkgEJ1O44HA
         jHKTBe4J+SSHUWVlWXqVHiC4RR2BC3C25qB381XSBqHg64n26csEytISkOfgH0yGggyv
         hrtQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798008235; x=1798613035;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=V1egITRx0tPdIGUO7IKi/WXHFYn+WOiXMlWjfRdG1a4=;
        b=sdPayiqj2Suy7q5AqJ8yDNBOHShGwHHAkoakvDA7K3PMET+gTdOtezpsjEVDnCJap/
         RFTc9uGM2pbzj7Vea5v4iEinTxy5nhQ4w/OjOQNgolbQVrupeLjkHMyCTrnrhk6jO0T5
         5QX9MEoa5c05IV2gUyMFWYRmZ/+hK7PYBYMjAK4VAOMH37RTTeAA/BLspzyeqavpQMdg
         EE1DHIx/yQw3yfXOLVNBNuAQ33UMJgHejIwgARkBturhjTrinf+iEIXo1MZApZXkyXqs
         wTCZZ1867Za/STJcXgXV3Wo0pC9Q4gdJIXl0VzUFz/qr3MMgmxktcXBbA/JHbDab781p
         B0Nw==
X-Gm-Message-State: AB4q+uGVOjWghWxnArfrggq0+YL6gCO8QVPe6DDxE0JM8EOk6MHBIenB
	VnWSlbXP0RXDOl0SufIoXHMAhP5MYf3GTfjCi2kOAkZI37SKYM2EISX0z9hoehkK9QA7KX3ZBHu
	Sh/YcALpu
X-Gm-Gg: AZFdTZfMjXouJ+WNsMS2cdBDPoybNX/7gNkUppoYsoP6dL3VnQ3Sg9aHasRXXHBgSsX
	AEWyubtVlKzT450uJ+7zXzQoXcnykXIHqv8fpbRFkUC8zuwevMB6RrkO1cCZbCyt1Kbpw2QeeFI
	xP4BpWLVnK6y76EWLWDBH72d2tl3SchvvtAAYIjFYLxYQfdTixkvresDhA8TOcTTE6aIPeqwdm6
	TsIjT/DrgUjlYAyFUWwjhRvliRr758/iMsYRbLvkywWEgs9KRerzM3azGp48nfuCPYzANoTokGq
	ZQc0Cz1a8Y/HtNQldh8PA+U1lupjnyaa+eca0c8l+ghA/3spasL2R5/lqfwL1VqCeztdkYBaQd0
	o5m4PazV/4DdAUtPTyDRMJ6Gi0kJyGjskZcI6ijxeJcxcO3vhVyFei5yKRK4u/uo4fr6mNT/0HB
	ljw7VpR4pQ35SN5amIzRHXsR4Y7toArQqEbFzdeYZa2uhucB7UrqphCaKWnlFz4EfMa29qV6ycw
	7OZyUPMc7iL0uuJ+Idzv9uO4JgF0Fou3Ei6LzICeNU/77S/shrRZHCXk5qFGEg4LCtwp4O1iVzh
	JcBuwQD5cD0q5+xmJOYf0pS8XSYZzexIfDQ0Tn7ECkaSpjjHzRbkZCkYFcRbrhY/gyntO4uJkIE
	OMxW0sXEWUXZPULwqIsRXovN6qfOoYYnejWtEVtrCrmHju9UpkNTQxCdTSLtX6nmrcl19gZJ2Xr
	/NaBePydebQ1U8T+fGGrLS6mFjPAn0zZmiI7003NwrvrgKPSYT6F5YC8op4pgrF6kvzoe7YiAK/
	INtq2y6LPTBrJWSgU94M+C5Gy2JYe3kNi8VvbTgG7p5oG/RFocvVxmHPsrcYBPy3iSBHubHEPPW
	od5xUxchMIQBATTzPYnqM5XVe+set7q2eg==
X-Received: by 2002:a05:6402:c517:20b0:6bb:ea98:5111 with SMTP id 4fb4d7f45d1cf-6d300086735mr1846727a12.28.1798007903249;
        Tue, 22 Dec 2026 22:38:23 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d51b307850sm53328a12.2.2026.12.22.22.38.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 22:38:22 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: ath11k@lists.infradead.org,
	linux-wireless@vger.kernel.org,
	Sathishkumar Muruganandam <quic_murugana@quicinc.com>,
	Jouni Malinen <quic_jouni@quicinc.com>,
	John Crispin <john@phrozen.org>,
	Kalle Valo <kvalo@kernel.org>,
	Shashidhar Lakkavalli <slakkavalli@datto.com>
Subject: [PATCH ath-next 2/6] wifi: ath11k: set the 4-address mode of a station at once
Date: Wed, 23 Dec 2026 07:38:12 +0100
Message-ID: <58902b9c271946d481013c9dc943ce4eb493847c.1797994692.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1797994692.git.julius@bairaktaris.de>
References: <cover.1797994692.git.julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_224357_768325_5397344E 
X-CRM114-Status: GOOD (  15.77  )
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

ath11k_mac_op_sta_set_4addr() leaves the command to the firmware to a work
item, and frames that are sent before it has run go out in the wrong mode.

mac80211 calls the operation from a context that may sleep. Send the
command there.

Fixes: 34c67dc36641 ("ath11k: fix 4-addr tx failure for AP and STA modes")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/core.h |  1 -
 drivers/net/wireless/ath/ath11k/mac.c  | 59 ++++++++++++--------------
 2 files changed, 26 insertions(+), 34 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/core.h b/drivers/net/wireless/ath/ath11k/core.h
index a0d725923ef24..ff1e0b4208587 100644
--- a/drivers/net/wireless/ath/ath11k/core.h
+++ b/drivers/net/wireless/ath/ath11k/core.h
@@ -550,7 +550,6 @@ struct ath11k_sta {
 	enum hal_pn_type pn_type;
 
 	struct work_struct update_wk;
-	struct work_struct set_4addr_wk;
 	struct rate_info txrate;
 	u32 peer_nss;
 	struct rate_info last_txrate;
diff --git a/drivers/net/wireless/ath/ath11k/mac.c b/drivers/net/wireless/ath/ath11k/mac.c
index f94ca58ea26fa..4d564cf72365b 100644
--- a/drivers/net/wireless/ath/ath11k/mac.c
+++ b/drivers/net/wireless/ath/ath11k/mac.c
@@ -5189,31 +5189,6 @@ static void ath11k_sta_rc_update_wk(struct work_struct *wk)
 	mutex_unlock(&ar->conf_mutex);
 }
 
-static void ath11k_sta_set_4addr_wk(struct work_struct *wk)
-{
-	struct ath11k *ar;
-	struct ath11k_vif *arvif;
-	struct ath11k_sta *arsta;
-	struct ieee80211_sta *sta;
-	int ret = 0;
-
-	arsta = container_of(wk, struct ath11k_sta, set_4addr_wk);
-	sta = container_of((void *)arsta, struct ieee80211_sta, drv_priv);
-	arvif = arsta->arvif;
-	ar = arvif->ar;
-
-	ath11k_dbg(ar->ab, ATH11K_DBG_MAC,
-		   "setting USE_4ADDR for peer %pM\n", sta->addr);
-
-	ret = ath11k_wmi_set_peer_param(ar, sta->addr,
-					arvif->vdev_id,
-					WMI_PEER_USE_4ADDR, 1);
-
-	if (ret)
-		ath11k_warn(ar->ab, "failed to set peer %pM 4addr capability: %d\n",
-			    sta->addr, ret);
-}
-
 static int ath11k_mac_inc_num_stations(struct ath11k_vif *arvif,
 				       struct ieee80211_sta *sta)
 {
@@ -5315,12 +5290,33 @@ static void ath11k_mac_op_sta_set_4addr(struct ieee80211_hw *hw,
 					struct ieee80211_sta *sta, bool enabled)
 {
 	struct ath11k *ar = hw->priv;
+	struct ath11k_vif *arvif = ath11k_vif_to_arvif(vif);
 	struct ath11k_sta *arsta = ath11k_sta_to_arsta(sta);
+	int ret;
 
-	if (enabled && !arsta->use_4addr_set) {
-		ieee80211_queue_work(ar->hw, &arsta->set_4addr_wk);
-		arsta->use_4addr_set = true;
-	}
+	/* The firmware ignores a 0 for WMI_PEER_USE_4ADDR */
+	if (!enabled)
+		return;
+
+	mutex_lock(&ar->conf_mutex);
+
+	if (arsta->use_4addr_set)
+		goto out;
+
+	ath11k_dbg(ar->ab, ATH11K_DBG_MAC,
+		   "setting USE_4ADDR for peer %pM\n", sta->addr);
+
+	/* If the firmware is gone, the recovery needs to know */
+	arsta->use_4addr_set = true;
+
+	ret = ath11k_wmi_set_peer_param(ar, sta->addr, arvif->vdev_id,
+					WMI_PEER_USE_4ADDR, 1);
+	if (ret)
+		ath11k_warn(ar->ab, "failed to set peer %pM 4addr capability: %d\n",
+			    sta->addr, ret);
+
+out:
+	mutex_unlock(&ar->conf_mutex);
 }
 
 static void ath11k_mac_op_sta_rc_update(struct ieee80211_hw *hw,
@@ -9965,10 +9961,8 @@ static int ath11k_mac_op_sta_state(struct ieee80211_hw *hw,
 
 	/* cancel must be done outside the mutex to avoid deadlock */
 	if ((old_state == IEEE80211_STA_NONE &&
-	     new_state == IEEE80211_STA_NOTEXIST)) {
+	     new_state == IEEE80211_STA_NOTEXIST))
 		cancel_work_sync(&arsta->update_wk);
-		cancel_work_sync(&arsta->set_4addr_wk);
-	}
 
 	mutex_lock(&ar->conf_mutex);
 
@@ -9983,7 +9977,6 @@ static int ath11k_mac_op_sta_state(struct ieee80211_hw *hw,
 		arsta->arvif = arvif;
 		arsta->peer_ps_state = WMI_PEER_PS_STATE_DISABLED;
 		INIT_WORK(&arsta->update_wk, ath11k_sta_rc_update_wk);
-		INIT_WORK(&arsta->set_4addr_wk, ath11k_sta_set_4addr_wk);
 
 		ret = ath11k_mac_station_add(ar, vif, sta);
 		if (ret)
-- 
2.53.0


