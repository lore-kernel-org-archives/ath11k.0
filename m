Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC14760A5BFC
	for <ath11k@archiver.kernel.org>; Mon, 28 Dec 2026 13:15:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oac0vOCW;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=X2qyAUFJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=R5k8EIvzb6RD+vfVEfvH52+WVV99A4RXtwbLrR9LNiE=; b=oac0vOCWQdiPoq
	Ysnl11+9Nih+zAVzhWUSrpLGa6NP6LVv7ILayUgrzBqlLG+TQnKV2af6Q3B2W5C/BsQsi8t9UKFxV
	nheRxzghe8sA35LayMzG5deGTFtxuEOflkmZDP6SWs7w9SXFDLJyKTGK0DVl5IFUFgUQKBPdn1I7Z
	aIF5OiUgQqB5RUt8LGHY2m2BNUbXRWZkCRMf6GE9nLO7zAVjL7mCSqCYWjlxELboaFagdkFCfpJiy
	ySc4zq4PLB+XpGVEx4oWqY0WExQRb2NeWP5iYX5rEfwJCNmrlaDA72LhxOYl2IkSLNLKp/YiqemM3
	hs9fU/BeNOOI8klZivPg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiAZp-00000002Jde-0ZFc;
	Mon, 28 Dec 2026 13:15:49 +0000
Received: from mail-ej1-x62e.google.com ([2a00:1450:4864:20::62e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiAZj-00000002JOA-1JBr
	for ath11k@lists.infradead.org;
	Mon, 28 Dec 2026 13:15:44 +0000
Received: by mail-ej1-x62e.google.com with SMTP id a640c23a62f3a-c59da68672dso834728966b.3
        for <ath11k@lists.infradead.org>; Mon, 28 Dec 2026 05:15:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798463742; x=1799068542; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=R5k8EIvzb6RD+vfVEfvH52+WVV99A4RXtwbLrR9LNiE=;
        b=X2qyAUFJd5hFUMiOGRJQG3zwbcdKFM36Bmg3qfliLUlAnQxSoBva/XYOLCA1vCM+gk
         QFAB2dhWRpHlI+oj++QthX2waAi+Gaw2yDbKYyJSZ3hE8kPDCf3r4DrMZ4+KF41KWfax
         Vr994Bem9H+u7StnIr5/JNhjqFj6zgGjtosLGn7RvP3OYVDb9rsQEMxKY7dTfsdes/Hj
         UNVBDeSl23v9aOcwLO6kTG8WjL4HiSLcffxDQT19GWCOCuQcoQP/JwslzfC9mjgeVAVj
         khNcDXSR8l2Xi6oPSKZYQocXqXQP92enIQBBCD/Aiz4Hd5+VV1kq8fNS+ZHGeshoicOA
         Q/+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798463742; x=1799068542;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=R5k8EIvzb6RD+vfVEfvH52+WVV99A4RXtwbLrR9LNiE=;
        b=rLMzbEzQJbdeB8zpBJpWm6iSwQuY+HNJdFarzQQuD2xBHgud0OX+zwguk71LhmrteW
         AmptN67YZLIkG1OHpfCQecPigvoTGOnuX/dllxHXKFQav4tNBrgM+ezoWV+xARrjEwP3
         QHpHjqV4FVLWuIrLmgmkLcoX8/jEfEUHTB0xIJcjzMdX3KcwMd8rzHrb07r64Lu8x3kH
         OjmWEFiyZJpf6pXtMi4Az+B5p8qyGotrifMv3VysdUaZiwSLjis+SZkVyZ67Z+ailiyC
         Zhg240Pg0VRv2ZMHi47BW+qUHWkVe0ZaRdii2qYai+tlKDLTisIwoNbddGx95up8+G8i
         UOLg==
X-Forwarded-Encrypted: i=1; AL+hErFUEl0dJg5w97hRO/c5cH/l89O5U6OIC6Thxb0xb7YEYVFaYr5M1pAvsJdHZSo5Rqm/KPE1Jxs=@lists.infradead.org
X-Gm-Message-State: AB4q+uFEBe5h5FC/SF3zbg4KTPCNhs+WWprO8iagIOYbvt8pzhByJS2U
	C9URs1fTjpbR/7GnkXT3rnyby1aa5p8GvFTNL5NpfaiXCULryIbWsbh8+OIDOMqz2g==
X-Gm-Gg: AZFdTZe3Y4C2SHjb1nNgopy2WtjCeiigUHLUzLve7StTreMJ8MkMBn+luI8z2AhrsNw
	BDxZ2yVCght/Ase/mBqSJblPpGq7s7Ezlp6rQSkbfDdm0i8r7Fq0Ad/eNUWyBX1tBFsU1fhr+zH
	rgDHts+MBrEvRi6cBI99X/R7QfQut6fK6ohr9O9ZDKLmPg9wRH7rHetpx50/+6yENRn+MKZ6R1L
	8ak7vDQOVxeA59dqOC5r0p4JqncWn8jb3+FHRF6kx+UJvdF2aGVNpVhI58FCpAyz8pdqByj9B4+
	tVDFIOs//9qa39kZ5kpIVKwhmi6c6OUU/Kh1efY+D2FE57JPQcaFWASdXdHyOT+PD8fE+vCarOA
	VeSPRGsmVeahHtoaZt1uSxj50HR7s5iie64UNboESZSBFOsLeCJzDrGL0VYdYVJ6huxieI+Xfzd
	tMwbUO2vw4uCDMCDpSR5Gu8Peeo4BsHJ4AdDZ9huR0jLxCSxKC/lpxji9PgWKfeDI6MAl8u+eD7
	biTTJs3XXfkqPDKzMCtpamN+kBjpDKDg5coK2PDeW9nK2HzJKQmtK2iw4SP3vTCEtZTxUwKawYr
	vqOLUYhbj8HHx+m7dPfJ2fjvWLWY+ZVBNoPOkl+1Ki3YbAJolCPMQTVITDoZgzmbi08NzpIkBwX
	qdlM9rDWZJDoNZnJrwI7vBo/Fi0n+8f9RISEqLag1PzXFV2Bux/CMQcbW3NuekovGzUy8zVSyVU
	kcVjQAwQWsLzjzeIS7mpPzh93MZJj3ItTfHAqdmxeQi8CEAYJPzZIQ+J1QFr0i2lW4qV1VXLHAs
	slZq7D+L3gYYq/dJJYvWEadaNB3GCF096jJ5gyTCByY5LJt1A7aNNdMQYReCwfy2KqLXJ524wDn
	1vl7whT0s3WD0Kz/SEJly+yS3sBet9fRG0XYXBqliWdlRFXs+cHhInCrKAlEj8QOsbqr/4aA2Vd
	9I02uIFb2
X-Received: by 2002:a17:907:d405:b0:c55:90dd:4ab9 with SMTP id a640c23a62f3a-c59ea5fc976mr1123005666b.5.1798463741482;
        Mon, 28 Dec 2026 05:15:41 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (pd9513ab7.dip0.t-ipconnect.de. [217.81.58.183])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a440027sm784844066b.1.2026.12.28.05.15.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 05:15:41 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Venkateswara Naralasetty <quic_vnaralas@quicinc.com>,
	Sriram R <sriram.ramachandran@oss.qualcomm.com>,
	Sven Eckelmann <sven@narfation.org>,
	Ramya Gnanasekar <quic_rgnanase@quicinc.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
	Kalle Valo <kvalo@kernel.org>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Pradeep Kumar Chitrapu <quic_pradeepc@quicinc.com>,
	Manikanta Pubbisetty <quic_mpubbise@quicinc.com>,
	Tamizh Chelvam Raja <tamizh.raja@oss.qualcomm.com>,
	Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>,
	Shashidhar Lakkavalli <slakkavalli@datto.com>,
	John Crispin <john@phrozen.org>,
	Carl Huang <quic_cjhuang@quicinc.com>,
	Balamurugan Selvarajan <quic_bselvara@quicinc.com>,
	P Praneesh <praneesh.p@oss.qualcomm.com>,
	Wei Zhang <wei.zhang@oss.qualcomm.com>
Subject: [PATCH ath-next 08/12] wifi: ath11k: keep the HE settings of a BSS over a restart
Date: Mon, 28 Dec 2026 14:15:28 +0100
Message-ID: <da74f31a944438a4bfe0cd8f2002fdd2a2903dca.1798033252.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798033252.git.julius@bairaktaris.de>
References: <cover.1798033252.git.julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_051543_467709_34A5928E 
X-CRM114-Status: GOOD (  11.68  )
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

mac80211 passes the BSS color, the OBSS PD thresholds, TWT and FILS
discovery or unsolicited probe responses to the driver when an AP starts
or when they change. ieee80211_reconfig() repeats none of them after
a firmware restart, and the new firmware does not know them. The AP then
sends its HE frames without the BSS color its beacons announce, and it
has lost spatial reuse, TWT and, on 6 GHz, the frames that make it
discoverable. As a client, BSS color collision detection and TWT are
gone.

mac80211 still holds all of them in the BSS configuration. Take them
from there while the interfaces are added again.

Fixes: 6d293d447670 ("ath11k: add TWT support")
Fixes: 3f8be640077a ("ath11k: add spatial reuse support")
Fixes: beb2f77297b0 ("ath11k: add handling for BSS color")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/mac.c | 29 +++++++++++++++++++++++++++
 1 file changed, 29 insertions(+)

diff --git a/drivers/net/wireless/ath/ath11k/mac.c b/drivers/net/wireless/ath/ath11k/mac.c
index 0dd59651880fc..9d1e15aa6c876 100644
--- a/drivers/net/wireless/ath/ath11k/mac.c
+++ b/drivers/net/wireless/ath/ath11k/mac.c
@@ -3554,6 +3554,32 @@ static bool ath11k_mac_supports_station_tpc(struct ath11k *ar,
 		chandef->chan->band == NL80211_BAND_6GHZ;
 }
 
+/*
+ * The settings of a BSS that mac80211 passes when they are made or change, but does
+ * not repeat after a firmware restart.
+ */
+static u64 ath11k_mac_bss_lost_on_restart(struct ieee80211_vif *vif,
+					  struct ieee80211_bss_conf *info)
+{
+	u64 changed = 0;
+
+	/* the setting is one of the radio, leave it alone when this BSS has no TWT */
+	if (info->twt_requester || info->twt_responder)
+		changed |= BSS_CHANGED_TWT;
+
+	if (vif->type == NL80211_IFTYPE_AP && info->he_support)
+		changed |= BSS_CHANGED_HE_OBSS_PD;
+
+	if (info->he_bss_color.enabled)
+		changed |= BSS_CHANGED_HE_BSS_COLOR;
+
+	if (info->fils_discovery.max_interval ||
+	    info->unsol_bcast_probe_resp_interval)
+		changed |= BSS_CHANGED_FILS_DISCOVERY;
+
+	return changed;
+}
+
 static void ath11k_mac_op_bss_info_changed(struct ieee80211_hw *hw,
 					   struct ieee80211_vif *vif,
 					   struct ieee80211_bss_conf *info,
@@ -3576,6 +3602,9 @@ static void ath11k_mac_op_bss_info_changed(struct ieee80211_hw *hw,
 
 	mutex_lock(&ar->conf_mutex);
 
+	if (ar->state == ATH11K_STATE_RESTARTED)
+		changed |= ath11k_mac_bss_lost_on_restart(vif, info);
+
 	if (changed & BSS_CHANGED_BEACON_INT) {
 		arvif->beacon_interval = info->beacon_int;
 
-- 
2.53.0


