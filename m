Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8653B606A334
	for <ath11k@archiver.kernel.org>; Wed, 23 Dec 2026 06:46:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CaXE9zFD;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=fa5DeGb9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=N0Q3XvnUNWUtz70mQsWMoOCL7A4TZ3M25dts+WQHVPg=; b=CaXE9zFD1ejQ60
	ZIhjbv3hVELGWj3u+VVsdmpNXAx/N9KRRI0Ow7QUT3QwkrRoYbjszAWsvc9/r4z4aQnuxZQ7s7s69
	d63Kz0440NFNy4x9TXdaxhV9S7zEYq/VWMsf0LwyOz/8gUM4IcWjZ9FWDUDplw4rrCpV1SGMhmhj9
	Ltu2+2zqpznJ4UdeI7oJ6AynQHwZng+eIj9DRTc3FBsq+7Esh8F/OAVspoud2M7FG8KOhde60/LRq
	qoe6z1TJh9RVN97I9nLpyrGLzom6EW/ID1i9JWh3IZaCH2xjw+gFKO7FdzVDIrRViW9SACVFKLnsy
	7lG93I/459PGoip29gwQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgG7L-0000000CdZi-0uAe;
	Wed, 23 Dec 2026 06:46:31 +0000
Received: from mail-ej1-x62b.google.com ([2a00:1450:4864:20::62b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgG75-0000000CdWA-16Vq
	for ath11k@lists.infradead.org;
	Wed, 23 Dec 2026 06:46:30 +0000
Received: by mail-ej1-x62b.google.com with SMTP id a640c23a62f3a-c526cd606f0so218997466b.3
        for <ath11k@lists.infradead.org>; Tue, 22 Dec 2026 22:46:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798008373; x=1798613173; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=N0Q3XvnUNWUtz70mQsWMoOCL7A4TZ3M25dts+WQHVPg=;
        b=fa5DeGb9aARSUFInVsIabJH+t5qwpa+s3Z2v1lCjpzorqr/zdpZ3lRXPy4aMnfYNYG
         jzFYyZgY946f1JuXgQ86BcZuosfhgEa/3qBKoN457jhUwSDc15MM4TIdX7FVyrevc2WT
         wS4mxzeXsmi2T7LSZB/H5OglH4XTM1K2JOqTr5iSmeGr9sM44wYqm7RjfBd4pn5VlV2b
         nsUupaOKJF704osXPgj/sbjkk1hAM+rT7kT4nVyePk1BdhCeI45l10YVkWw3aL0bJttR
         JHUvEd84eutYXnNbAyQAo7BJzvgqOR7iqTEjDs3cVBYcpT2LDOGzPh9SzRD/woDkjcFb
         uCUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798008373; x=1798613173;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=N0Q3XvnUNWUtz70mQsWMoOCL7A4TZ3M25dts+WQHVPg=;
        b=BLIgYOk/p2KBtP804FrUBofhVBnd0ddH5vfTOxt90K/2RutD3jctsVAze29z3EHlLK
         hwLH+VvsLzrrqOcZookxpp30gmotnN6DVs5ueGp5A2MSZfs0TOd9Y+NyJYyYVrN7s10k
         hoR7Z/1ECfeBeNiLjudxFtVdbdv/b1tEgFJI/QbekCiaeJSd/2bockrCwZsRkX4NmFPh
         AiIaooxqM3fcUT2hrGJCe+Ric/ImNnHagvICVqPNGHL42fWYjLLKRcuYaBenVbnm3iDD
         7pYgljH1bt7C3Y+RNbY9ABaMcCVcwlXwbGWwXcvOyp3Yz4fAA02MkJ/umzATgNdn+LL9
         ifbQ==
X-Forwarded-Encrypted: i=1; AL+hErFdGdDDhtoqGCSxr2ADIuKQKqtB/A6k9vKNZW9W2NZy/0Hsy9ydU9OM5zxfDdaaPmjLQB06tdo=@lists.infradead.org
X-Gm-Message-State: AB4q+uEQMSfKVuAQmfDUKAzhi6gC4UoXkR2Ej5Af+R/Lnb1Z6wNKJU0h
	NjZwXh89wdK+XkgPV0JkCflL2ZgyATRp5O6yiL8FmUSeHga2bMR30JABimTYdSJYzA==
X-Gm-Gg: AZFdTZdEtwHdlOPyx6JKo16BDC4vSzVB6QVvSNykKXSln3z2adstDyVWvZ3sl6yB5/m
	GIJ6Y3s2HVIcd7TZSqbKD3RfxJn6I5DCetwoekzme793LmJwhN8R8vPI+i3ibpge5gY08LBDy5w
	67aL3AH7rIm1KtzjJRlHPk+JAvjbg/HoYyKzWGWA+fQSD/HfBdDkcXgphILMkN2HTsJPQPSMWjU
	SbAsW26ZOttN9DX37NfxAGrbK9FgHbiZPIklJCR/W5xv0jCTZWAZl2HN4qovlBl9a0DWAl+AQ5R
	iSOt+S6999sbTn7OxlO1QZ6VNtiKQGyLGK1aLq6m5QszngMo6unEAM4yULAmFtYgqp/ie8tS3Uu
	QhdowsGXL5SCEYUHTRQnYeeCXQ6n81cVI7/Gn1P9Q8gyE78b6C64c33EiYrUBtZdITDU08DnKBf
	BwOCKDPIlmeAVNWMot3+Mm4EKbjh5s65nducVcJs+HC0KSX2d/7gB6cnZ+iLCeh+Y2kM2OUHsZo
	SW2bvzhiQA/whVNUgz6RG0/y2TNMrV3/cT4OUQjlFaOo/7e73n9KGcxW371TyX6nfXmD50dT74+
	weQ04tQKULdgapYVWBg+vfr6AGYcwee/SxxcJIVaPQ11clWNKLoYaQt+jQh18bUz81h0iscWHgV
	931EFx17YaJemq7D1jwtykrO5r8RTnRs/ciDzAx3m8j4DfQXcaJF3ilHf2YdY3dfTJUQvmlCMs4
	2+UAOQu50qF5Jg6P9gzzIOsEJmVRbqguOk2A1/PsOXNkrxXOwprDRa+7r9AAe+Er/bMmr9a9DGZ
	xKvj1q9Tb9aL4eLTE/PY61dosovShZKuMIU9pY2l0o/IPsoclYuXo6VhwLPoDJCOiT2hWK20NuS
	gOCc4s1XMsSzLWp6P7+cpUhqv5UluanB3Q==
X-Received: by 2002:a17:907:608c:b0:c55:8bbc:fb with SMTP id a640c23a62f3a-c59ea7f07bcmr325518566b.9.1798008373374;
        Tue, 22 Dec 2026 22:46:13 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a660d0asm303738766b.83.2026.12.22.22.46.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 22:46:12 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	Jeff Johnson <jjohnson@kernel.org>,
	Felix Fietkau <nbd@nbd.name>,
	Alexander Wetzel <alexander@wetzel-home.de>
Subject: [PATCH wireless-next 3/4] wifi: mac80211: let drivers encrypt the group frames of AP_VLANs
Date: Wed, 23 Dec 2026 07:46:07 +0100
Message-ID: <fe1005a072beecb1a71c9d1fb9beb49b96b8ce97.1798007919.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798007919.git.julius@bairaktaris.de>
References: <cover.1798007919.git.julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_224615_795561_2A679451 
X-CRM114-Status: GOOD (  24.77  )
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

The GTK of an AP_VLAN interface never reaches the driver, as it could not
tell it from the one of the AP. The broadcast and multicast frames of
dynamic VLANs are encrypted in software, and take the 802.11 transmit
path, even where the hardware holds several group keys per BSS.

Add IEEE80211_HW_SUPPORTS_AP_VLAN_GTK for such drivers. set_key() then
gets these GTKs too, marked with IEEE80211_KEY_FLAG_AP_VLAN, and a frame
names its key in control.hw_key as any other frame does, so the driver
still needs to know nothing about the interface. With a key in the
driver, the frames can use the multicast encapsulation offload as well.

The driver may refuse a key, for example when it has no slot left; it is
then used in software as before. A frame of an AP_VLAN that has no key
reaches the driver without one, and must not get the key of the AP.
4-address interfaces are left out: their group frames go to one station,
with its pairwise key.

Multicast to one VLAN on an IPQ8074 access point (ath11k, four Cortex-A53,
CCMP with the crypto extensions, 54 Mbit/s basic rate, mean of three
runs), key in software and in hardware:

  frame size           1316 bytes        200 bytes
  cycles per frame     80.6k -> 68.6k    74.2k -> 61.0k
  CPU busy             4.9% -> 3.9%      6.3% -> 5.0%

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 include/net/mac80211.h | 12 ++++++++++++
 net/mac80211/debugfs.c |  1 +
 net/mac80211/key.c     | 15 ++++++++++++---
 net/mac80211/tx.c      | 29 +++++++++++++++++++++++------
 4 files changed, 48 insertions(+), 9 deletions(-)

diff --git a/include/net/mac80211.h b/include/net/mac80211.h
index a825801fda50e..9c925c974407f 100644
--- a/include/net/mac80211.h
+++ b/include/net/mac80211.h
@@ -2398,6 +2398,9 @@ static inline bool lockdep_vif_wiphy_mutex_held(struct ieee80211_vif *vif)
  *	(set by mac80211 from the sta->spp_amsdu flag)
  * @IEEE80211_KEY_FLAG_CIP: This key is used for the Control Integrity
  *	Protocol, and is either a pairwise key or a CIGTK.
+ * @IEEE80211_KEY_FLAG_AP_VLAN: This key is the GTK of an AP_VLAN interface on
+ *	the given AP interface (set by mac80211, only with
+ *	%IEEE80211_HW_SUPPORTS_AP_VLAN_GTK).
  */
 enum ieee80211_key_flags {
 	IEEE80211_KEY_FLAG_GENERATE_IV_MGMT	= BIT(0),
@@ -2413,6 +2416,7 @@ enum ieee80211_key_flags {
 	IEEE80211_KEY_FLAG_GENERATE_MMIE	= BIT(10),
 	IEEE80211_KEY_FLAG_SPP_AMSDU		= BIT(11),
 	IEEE80211_KEY_FLAG_CIP			= BIT(12),
+	IEEE80211_KEY_FLAG_AP_VLAN		= BIT(13),
 };
 
 /**
@@ -3108,6 +3112,13 @@ struct ieee80211_txq {
  * @IEEE80211_HW_PER_STA_AP_GTK: Install GTKs to the AP STA entry instead
  *	of with %NULL sta.
  *
+ * @IEEE80211_HW_SUPPORTS_AP_VLAN_GTK: The driver takes the GTKs of AP_VLAN
+ *	interfaces, marked with %IEEE80211_KEY_FLAG_AP_VLAN, besides the ones
+ *	of the AP interface, and encrypts a group-addressed frame with the key
+ *	in its control.hw_key. It may refuse such a key, which is then used in
+ *	software. It must not encrypt a frame that comes without a key with
+ *	the GTK of the AP.
+ *
  * @NUM_IEEE80211_HW_FLAGS: number of hardware flags, used for sizing arrays
  */
 enum ieee80211_hw_flags {
@@ -3170,6 +3181,7 @@ enum ieee80211_hw_flags {
 	IEEE80211_HW_STRICT,
 	IEEE80211_HW_SUPPORTS_NDP_BLOCKACK,
 	IEEE80211_HW_PER_STA_AP_GTK,
+	IEEE80211_HW_SUPPORTS_AP_VLAN_GTK,
 
 	/* keep last, obviously */
 	NUM_IEEE80211_HW_FLAGS
diff --git a/net/mac80211/debugfs.c b/net/mac80211/debugfs.c
index 1a472e9d8cc90..081dc3a7f3b97 100644
--- a/net/mac80211/debugfs.c
+++ b/net/mac80211/debugfs.c
@@ -468,6 +468,7 @@ static const char *hw_flag_names[] = {
 	FLAG(STRICT),
 	FLAG(SUPPORTS_NDP_BLOCKACK),
 	FLAG(PER_STA_AP_GTK),
+	FLAG(SUPPORTS_AP_VLAN_GTK),
 #undef FLAG
 };
 
diff --git a/net/mac80211/key.c b/net/mac80211/key.c
index 56ebaa9d1b2e9..fd24a490e263b 100644
--- a/net/mac80211/key.c
+++ b/net/mac80211/key.c
@@ -189,11 +189,20 @@ static int ieee80211_key_enable_hw_accel(struct ieee80211_key *key)
 	if (sdata->vif.type == NL80211_IFTYPE_AP_VLAN) {
 		/*
 		 * The driver doesn't know anything about VLAN interfaces.
-		 * Hence, don't send GTKs for VLAN interfaces to the driver.
+		 * Hence, don't send GTKs for VLAN interfaces to the driver,
+		 * unless it can keep them apart from the ones of the AP. The
+		 * group frames of a 4-address VLAN use the PTK.
 		 */
 		if (!(key->conf.flags & IEEE80211_KEY_FLAG_PAIRWISE)) {
-			ret = 1;
-			goto out_unsupported;
+			if (!ieee80211_hw_check(&key->local->hw,
+						SUPPORTS_AP_VLAN_GTK) ||
+			    sdata->wdev.use_4addr ||
+			    key->conf.keyidx >= NUM_DEFAULT_KEYS) {
+				ret = 1;
+				goto out_unsupported;
+			}
+
+			key->conf.flags |= IEEE80211_KEY_FLAG_AP_VLAN;
 		}
 	}
 
diff --git a/net/mac80211/tx.c b/net/mac80211/tx.c
index ed12ceb05b216..facc2042f3754 100644
--- a/net/mac80211/tx.c
+++ b/net/mac80211/tx.c
@@ -4779,6 +4779,11 @@ static bool __ieee80211_tx_8023(struct ieee80211_sub_if_data *sdata,
 
 	control.sta = pubsta;
 
+	if (sdata->vif.type == NL80211_IFTYPE_AP_VLAN)
+		sdata = container_of(sdata->bss,
+				     struct ieee80211_sub_if_data, u.ap);
+	info->control.vif = &sdata->vif;
+
 	drv_tx(local, &control, skb);
 
 	return true;
@@ -4810,6 +4815,7 @@ static void ieee80211_8023_xmit(struct ieee80211_sub_if_data *sdata,
 {
 	struct ieee80211_tx_info *info;
 	struct ieee80211_local *local = sdata->local;
+	struct ieee80211_vif *vif = &sdata->vif;
 	struct ieee80211_chanctx_conf *chanctx_conf;
 	struct tid_ampdu_tx *tid_tx = NULL;
 	struct sk_buff *seg, *next;
@@ -4866,7 +4872,9 @@ static void ieee80211_8023_xmit(struct ieee80211_sub_if_data *sdata,
 	}
 
 	info->flags |= IEEE80211_TX_CTL_HW_80211_ENCAP;
-	info->control.vif = &sdata->vif;
+
+	/* the key of a group frame is found by the AP_VLAN */
+	info->control.vif = sta ? &sdata->vif : vif;
 
 	if (key)
 		info->control.hw_key = &key->conf;
@@ -4898,11 +4906,20 @@ static bool ieee80211_check_mcast_offload(struct ieee80211_sub_if_data *sdata,
 {
 	struct ethhdr *ehdr = (struct ethhdr *)skb->data;
 
-	if ((ieee80211_vif_is_mld(&sdata->vif) &&
-	     (sdata->vif.type == NL80211_IFTYPE_AP &&
-	      !ieee80211_hw_check(&sdata->local->hw, MLO_MCAST_MULTI_LINK_TX))) ||
-	    (sdata->vif.type == NL80211_IFTYPE_AP_VLAN &&
-	     !sdata->wdev.use_4addr))
+	if (sdata->vif.type == NL80211_IFTYPE_AP_VLAN) {
+		if (sdata->wdev.use_4addr ||
+		    !ieee80211_hw_check(&sdata->local->hw, SUPPORTS_AP_VLAN_GTK))
+			return false;
+
+		sdata = container_of(sdata->bss, struct ieee80211_sub_if_data,
+				     u.ap);
+		if (ieee80211_vif_is_mld(&sdata->vif))
+			return false;
+	}
+
+	if (ieee80211_vif_is_mld(&sdata->vif) &&
+	    sdata->vif.type == NL80211_IFTYPE_AP &&
+	    !ieee80211_hw_check(&sdata->local->hw, MLO_MCAST_MULTI_LINK_TX))
 		return false;
 
 	if (!is_multicast_ether_addr(skb->data) ||
-- 
2.53.0


