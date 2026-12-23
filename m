Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECDB1606A31A
	for <ath11k@archiver.kernel.org>; Wed, 23 Dec 2026 07:32:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XzvuWx4C;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=Nk5hLbKw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Date:Subject:Cc:To:From:Message-ID:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=c7ACChGP3bcxlqqNfVC9LrUHk0j/p4b/NZZTBbFojzI=; b=XzvuWx4CBjqNjAP3rxJkcZz78O
	LwYt728GfPKaPR02O4tOttZK54cLIkuoM4jFsjVwwt19RSO1u0q6sRyG6Xr6Tfmty+OUhxv9JOtQ5
	qTpgRB+ADQj/SaGZwWByWp2jQgYHrEUH3KMqtVYEGeZGFLyBFGHoS1UTezw98dupjYVxNsA/AkH4f
	qeLf/SCtz5GbyNhPbFSpYlfD3ctfLW7glPTpgkWRtmPLEKziUBDBM7V4qbPqLM6kN5rKSrrKaf9/o
	8LlsfToMnl5fqrnPHJArRnFjDDFN5M1Jo+BY9fhTdPzYzdQ+yJM219GTRnzBfJXtxBGO4vgy/FspB
	VlNMLKUg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgGpX-0000000ChbQ-08m8;
	Wed, 23 Dec 2026 07:32:11 +0000
Received: from out162-62-57-87.mail.qq.com ([162.62.57.87])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgGpT-0000000Chb5-3vn8
	for ath11k@lists.infradead.org;
	Wed, 23 Dec 2026 07:32:10 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1798011117; bh=c7ACChGP3bcxlqqNfVC9LrUHk0j/p4b/NZZTBbFojzI=;
	h=From:To:Cc:Subject:Date;
	b=Nk5hLbKw5gxedkDvAIchHh93+7wUazhrfuYtQJNwuBB0osSjwiokpMtU6KXkSNAP4
	 mJybQKnnv4o6PMcFwTgHt2FJvq1saHsBzRAJAozMhZvcsmQRlaI/+34DCX6s+ngU+F
	 qOLJmxp+vKxAscmo+Uea+6x4xhPyMRpP41AwOl6w=
Received: from server36.. ([2001:da8:b000:6213:a00f:43e9:a344:9fa6])
	by newxmesmtplogicsvrszc56-0.qq.com (NewEsmtp) with SMTP
	id 7F6A8862; Wed, 23 Dec 2026 15:31:54 +0800
X-QQ-mid: xmsmtpt1798011114tk8dz4vbm
Message-ID: <tencent_109D5C431648FB293F71DC604ADCE414C609@qq.com>
X-QQ-XMAILINFO: N/WmRbclY25Gtq/EWKSesU27TN6Uhk8jCRK4E+JqoecyUaL8PocPbUuoVZ5iF/
	 //0rwm4MzaQzAEGESG6ij6Ce3/hLUJPw8Ad0NKCUKTuz57QuocDzDy8hSCMnZioVmhWPugj+PIWS
	 h2PP/KENLUGwPdnV3nUOhL+fg0yLoSbqlesN5s3JyxSLDpIPZg2HGzCuv1SI5lZT4GvVJtQjWmxq
	 aTcPKYUNZGnBB32JjlP2uAmPVuEuuKGPf5GrOuHoh4/RqnNOVOZKIo/qR5MVzVyve8yiDbjtH3DS
	 x68nM1RSkjWKV6/9e/9ml4hVoTTSRjBKKLAa9nRV/QRFHntx72cvp7K2iZmLOyA/0INMfNYblinI
	 ed41w+mU/gg7V+fZ1qw0JydexoZ5z7+BZZBnD+lLoXF5ve5Zb96QWeCtdG6tp1Tug3H3vOg17reE
	 vAM0U5EWstMc+doQ81qs0/+lZv+rSigM5sV3lkbjawoihRvJSHZ0GFTamSo3uBoHuwy6CeRElPjv
	 d7TIMxscVQTPUetwHUu13O32MDSJiOpjfIQTeiXIgJedKJ/iZTl5+OzDgNI1bhbRzJ91/tPnB96F
	 dB6MLvYvlMR0vjHje4mdaWPOi7AFO/RU6jfpzJULlk9HT/dbEVMAMpP2mRis07h/bP2OAgBONuQb
	 ty00jQL9NzbgHp/BxSuXMx1oFMS6pMpUH7eGaJWKxgekw34loil9esWVmqI25ykJfPWWmKdlCtlJ
	 lBOaFtiehX8R8UXi5cb+b0hETNZm0YK76/D6jjkJfEoMbX0AhJt0+FLxyzo6+90eKiT1x5oe5uQp
	 UCYbF+r0y0ONhjt1E1GBm7DDUS6xiwQSMtMbaygnaYveeK8/JYFG8X1qlXYqOFhJOL3Mkvq13tdp
	 FknE7kbbMwvv81gSvVFJiuHbbXM4ymExehtz6jANsuLkO81b2OuCdY0ubV5L8ndGZEGx6wHQgGnV
	 IxrH7wzPQ44blN4D6rjJgOq/0q+E/oShlfc+P8eYX/F56Jh6gDP+082cFdmTyfsXOJ6zdS1klsVT
	 wpZzQFHEhjVEVN16f5e2u1JoCF1b66mC93VCIyHtN5F26fWMTLUOJ31/WHuVxUdPQ1lAD5snq0tB
	 6uvg4k
X-QQ-XMRINFO: MPJ6Tf5t3I/ylTmHUqvI8+Wpn+Gzalws3A==
From: Syh-Xiong <1850029304@qq.com>
To: jjohnson@kernel.org
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	Syh-Xiong <1850029304@qq.com>
Subject: [PATCH] wifi: ath11k: fix TOCTOU use-after-free of ap_sta in ath11k_bss_assoc()
Date: Wed, 23 Dec 2026 15:31:52 +0800
X-OQ-MSGID: <20261223073152.2284868-1-1850029304@qq.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_233208_528708_34BC0206 
X-CRM114-Status: GOOD (  11.88  )
X-Spam-Score: -1.8 (-)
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ath11k_bss_assoc() has a time-of-check-to-time-of-use (TOCTOU) race on
the AP station pointer 'ap_sta'.  The pointer is obtained with
ieee80211_find_sta() while holding rcu_read_lock(), i.e. that is the
"check" phase where the station is looked up and assumed valid.  The
RCU read lock is then released, and the function performs several
sleeping operations (WMI command submission and a wait of up to one
second for the peer assoc confirmation) before dereferencing ap_sta
again in ath11k_setup_peer_smps(), which is the "use" phase.

ieee80211_find_sta() only guarantees that the returned struct
ieee80211_sta pointer is valid while the RCU read lock is held.  A
concurrent station removal between the check (under RCU) and the use
(after rcu_read_unlock()) can therefore free the station, so the later
dereference of ap_sta->deflink.ht_cap and ap_sta->deflink.he_6ghz_capa
is a use-after-free, and the capability values used for the SMPS
configuration may come from a reallocated object.

Close the TOCTOU window by copying ht_cap and he_6ghz_capa into local
variables during the RCU read section, mirroring the existing he_cap
copy, and use those local copies after rcu_read_unlock() so that ap_sta
is never dereferenced outside the RCU critical section where its
validity was checked.

Fixes: d5c65159f289 ("ath11k: driver for Qualcomm IEEE 802.11ax devices")
Signed-off-by: Syh-Xiong <1850029304@qq.com>
---
 drivers/net/wireless/ath/ath11k/mac.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/mac.c b/drivers/net/wireless/ath/ath11k/mac.c
index 74e552149bcd..8afa91dc6668 100644
--- a/drivers/net/wireless/ath/ath11k/mac.c
+++ b/drivers/net/wireless/ath/ath11k/mac.c
@@ -3118,6 +3118,8 @@ static void ath11k_bss_assoc(struct ieee80211_hw *hw,
 	struct ath11k_peer *peer;
 	bool is_auth = false;
 	struct ieee80211_sta_he_cap  he_cap;
+	struct ieee80211_sta_ht_cap ht_cap;
+	u16 he_6ghz_capa;
 	int ret;
 
 	lockdep_assert_held(&ar->conf_mutex);
@@ -3137,6 +3139,8 @@ static void ath11k_bss_assoc(struct ieee80211_hw *hw,
 
 	/* he_cap here is updated at assoc success for sta mode only */
 	he_cap  = ap_sta->deflink.he_cap;
+	ht_cap = ap_sta->deflink.ht_cap;
+	he_6ghz_capa = le16_to_cpu(ap_sta->deflink.he_6ghz_capa.capa);
 
 	ath11k_peer_assoc_prepare(ar, vif, ap_sta, &peer_arg, false);
 
@@ -3164,8 +3168,7 @@ static void ath11k_bss_assoc(struct ieee80211_hw *hw,
 	}
 
 	ret = ath11k_setup_peer_smps(ar, arvif, bss_conf->bssid,
-				     &ap_sta->deflink.ht_cap,
-				     le16_to_cpu(ap_sta->deflink.he_6ghz_capa.capa));
+				     &ht_cap, he_6ghz_capa);
 	if (ret) {
 		ath11k_warn(ar->ab, "failed to setup peer SMPS for vdev %d: %d\n",
 			    arvif->vdev_id, ret);
-- 
2.34.1


