Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E65E860A6F77
	for <ath11k@archiver.kernel.org>; Mon, 28 Dec 2026 13:15:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4++15hPe;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=hO9pwbYD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=H+3GDB0ZpvHznV9toAE4e8JoCSYivi63yCQkKggndKo=; b=4++15hPe4GIfMa
	CzMrYkz0NTBoz2uPC2DsaF9GQX/s7+OjlSwMuuyY2mJM18mIozSK48+hLAdG9jIgaOyMFcti7BwqS
	icVGUly+P5c4A3PWsDJ01JSHVwV7++ryvsEjgSPtv4h9N4jeksVgcNMNuqLsVEjyY63ZkPs/XAvd0
	jXlfiYVgw53iXCYVXAQJHqyW2QBODMP9bGwdoHcUohvxFWeATuZFv+PyvmeDsQojvbXp/vxBLZpy1
	X76S56qOmga+3yc9gwHWDpl915VIcPMrIXSI/fW/1NEDWCsySGwe735rIiHtfI0Itz14KbxpuSkgc
	la1A3EFZltwtBQSXnk6g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiAZs-00000002Jmk-1ZUV;
	Mon, 28 Dec 2026 13:15:52 +0000
Received: from mail-ej1-x62d.google.com ([2a00:1450:4864:20::62d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiAZk-00000002JPj-2Eia
	for ath11k@lists.infradead.org;
	Mon, 28 Dec 2026 13:15:46 +0000
Received: by mail-ej1-x62d.google.com with SMTP id a640c23a62f3a-c56c646b924so717436366b.3
        for <ath11k@lists.infradead.org>; Mon, 28 Dec 2026 05:15:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798463742; x=1799068542; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=H+3GDB0ZpvHznV9toAE4e8JoCSYivi63yCQkKggndKo=;
        b=hO9pwbYDsGux2JrXjRt2ohWZ80bu/KOTTLNpgw5rWHTkZolfM3M/7Xi4XDJNM+gJy2
         jRJLDXMg1kDhGiIUDoCEHWKTygCwIF1VOmH6NRUWKPi/e9nzrRjovqUOIFjHM/eA2aeP
         OszB9Ek5jcdxNlvvSYFmiLtGNF3Pqo/c8+4m2j/doAo4SDHDvvlgsToTABtQMEA0Jx2D
         1+3n51zoSISPrjwziDyh+Tv4/2bAT3Ve5S/KZFqkT91c6jLmSLqVF2iaIeWQgfJabtt4
         Eo4gbva468J37C44ktw9glJHYryRSHLeV5Hosg8cDBunJDQSQ2a39JEUV9dHBNiA5XH+
         WXjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798463742; x=1799068542;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=H+3GDB0ZpvHznV9toAE4e8JoCSYivi63yCQkKggndKo=;
        b=yGQ9U4ySjFTn3EWnMH4cgU53VBEoS/hsORUoZsz+BZKnKCX6odrnnpMJTahaUG5URF
         XoR7i+a1rUEeMez014uEtOA3QdilvQxYkyuJtUT0rFcn40MS46+kkPcI3NVSRoJavWSO
         u3x/2Loo+1xYqq01Zbc7dIiO7QT9k0ItpwGgRpTnQqI/dgs/s2X95kK85WMQGWleaU8E
         GMGwP0IfY7kmXX9gOy959xvmkt0tyICYRuFomjJd3MmJSic+wjFcRNyMEkF9Xp7U0gOy
         PNeE277Ch6JjNIY7Tc5S6Ct520t8gxYh7n0nsMiqS8et65O52P7D1cOxw6cDO1KsSSnA
         UCNA==
X-Forwarded-Encrypted: i=1; AL+hErHTb0FH08vox/Gh5+wJQoeq5oncGdhb3sWTUZnPxtNB0kstJcDBD1EVpsZhnyXgV0nKVOa3QqE=@lists.infradead.org
X-Gm-Message-State: AB4q+uGtY6/LVn2ZqoC4782G9Ovgq5HhhYJyg2lZ10P0HOaywUbeXgUs
	oNsu1gIB0Y5n+FqGpm2lSo5KDPeGB+1kP749ZHw5Jb4vxhRskMj6xioTyFk+eofX3A==
X-Gm-Gg: AZFdTZdfRYKGznlOhZTee3Ojf4X6nd+oDAo6rNHxvHhRUZT6EuWDxeFnP5FxoCO6XDa
	oEAItcdt+u2Ryatb4tXI16OMR6UFStyerJSwjlCIAP9q71XU2aQ4yYC1XgUZLA94tdGaGcaQRov
	Rb3/hdxGqzhpJgcctClDt6EWZJPU1ttSYuNOtRQO07l4jDywm9DswU7x6xbURO2iwHCHlsRBWHq
	fUS9QOytJ8oYnpzkAo0N0MOMqsZoA9v3plUWc5TlAuqkvtBqsVwF6kYGeq2rRpFCgFHRdgTU2Zt
	I0uh/d7og1kCuAKp1o5Hv8FEf4ayNwHrvY4rcWGkBktdQ8EBpnQeHwjAWhkj+la6RE8MKUiz4m6
	ssXlOPIJTHD4/LFlPgwkynrj7A1bOaLOxvuAeFHcmcNxTfPA5xS/Ylzx95fxbdNWCqg+oeNRe7c
	pBiS0VHjv7tUegvR3bdZsu0h8A9uWlQyN1lnqiSwZQJw5A+zfbRAU66kBGnlOadqawPpKLhhprf
	qe7rCT8vsq6zC+PtFCu+aBM8XskZVyk1IHVXG7Bqq9CMcV9zwoc6s70xK/efpgGxhPT2FDwc07r
	xXqec4I6hO0YYGDgPbVnUPpaZhVoaQFMOcGd8GuMqP05AheAirBFfOVAyb1GwLAX32QxpLqYf84
	EovZhXxil1NBsPLNamc+yD9udu5QQE5YqnQpNI/RR39An8EFghAq5MIc71/orVtHMxSEIzUHFqY
	A7EzObsP1mWKE2VJ0HvFbl4eUjwgerBJcp93gUKC/UkgeC2nKKBiLZS5XN6tzRzV3PlP3s3xKq8
	3QS2b9JuPZfbwMkFhfXKrWVG9knkPpWwakRAqaGEqWKqsUD6eTgsCUKNWiVFeJFaiJ5S60Ec+GF
	hL3p2jpfcOQAQcJT5aoLk/iNftfJIRJPGpu3ADseRnFBJ8VzTrGRjiZCiqlIUi9gDWFTsc80Twa
	HEZ1OXsY/
X-Received: by 2002:a17:907:86a5:b0:c56:c70a:7fcc with SMTP id a640c23a62f3a-c59ea801397mr1134344966b.15.1798463742402;
        Mon, 28 Dec 2026 05:15:42 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (pd9513ab7.dip0.t-ipconnect.de. [217.81.58.183])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a440027sm784844066b.1.2026.12.28.05.15.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 05:15:42 -0800 (PST)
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
Subject: [PATCH ath-next 09/12] wifi: ath12k: keep the HE settings of a BSS over a restart
Date: Mon, 28 Dec 2026 14:15:29 +0100
Message-ID: <dae9eb28858e183939d64ead54c6345d959c3f27.1798033252.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798033252.git.julius@bairaktaris.de>
References: <cover.1798033252.git.julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_051544_639834_074BA349 
X-CRM114-Status: GOOD (  11.86  )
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

mac80211 passes the BSS color, the OBSS PD thresholds and TWT to the
driver when an AP starts or when they change. ieee80211_reconfig()
repeats none of them after a firmware restart, and the new firmware
does not know them. The AP then sends its HE frames without the BSS
color its beacons announce, and it has lost spatial reuse and TWT. As a
client, BSS color collision detection and TWT are gone.

mac80211 still holds all of them in the BSS configuration. Take them
from there while the interfaces are added again.

Fixes: d889913205cf ("wifi: ath12k: driver for Qualcomm Wi-Fi 7 devices")
Fixes: 7b789ea39045 ("wifi: ath12k: support OBSS PD configuration for AP mode")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath12k/mac.c | 25 +++++++++++++++++++++++++
 1 file changed, 25 insertions(+)

diff --git a/drivers/net/wireless/ath/ath12k/mac.c b/drivers/net/wireless/ath/ath12k/mac.c
index 74dba647661e7..73b6611b458b7 100644
--- a/drivers/net/wireless/ath/ath12k/mac.c
+++ b/drivers/net/wireless/ath/ath12k/mac.c
@@ -4952,6 +4952,28 @@ static int ath12k_mac_config_obss_pd(struct ath12k_link_vif *arvif,
 	return 0;
 }
 
+/*
+ * The settings of a BSS that mac80211 passes when they are made or change, but does
+ * not repeat after a firmware restart.
+ */
+static u64 ath12k_mac_bss_lost_on_restart(struct ieee80211_vif *vif,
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
+	return changed;
+}
+
 static void ath12k_mac_bss_info_changed(struct ath12k *ar,
 					struct ath12k_link_vif *arvif,
 					struct ieee80211_bss_conf *info,
@@ -4975,6 +4997,9 @@ static void ath12k_mac_bss_info_changed(struct ath12k *ar,
 
 	lockdep_assert_wiphy(ath12k_ar_to_hw(ar)->wiphy);
 
+	if (ath12k_ar_to_ah(ar)->state == ATH12K_HW_STATE_RESTARTED)
+		changed |= ath12k_mac_bss_lost_on_restart(vif, info);
+
 	if (changed & BSS_CHANGED_BEACON_INT) {
 		arvif->beacon_interval = info->beacon_int;
 
-- 
2.53.0


