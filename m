Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66FC2606A696
	for <ath11k@archiver.kernel.org>; Tue, 22 Dec 2026 21:52:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gPIL4qfC;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VnTpYQom
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=ER8HV3hnaCwZopHmSh+V6bm3Mk77tBRIe8oFSvalgG8=; b=gPIL4qfCwwcgKrNgC0JW0LebGr
	d0TlNP4/NGNLXfg3V0u2JXlC3bu2day5ClYeERr4xpI7YUjDT4ADJHBuBmMnJ53gm2VS+ta0FMa6z
	w/E9B6Uef0Ujbgxp+cwjF0hMe1S5cUDaytvw+gBiIgaeTVsv0/uto9Gsd7PWgLnigZlR2RIkVT0K9
	/NqMlXauv4kQOZwagFBky2Hkedne6J6bUY5lnYxFMl61OxCTbt2bjd519K5myAQp2AQBaodeO7OAQ
	6ZunwIpN2OAfhmrGnAOaer8E2dE/EZT3SqymmntoPY/oz9BlJanqBPeUFrOw3Fy/+KjmfIxx4noUc
	ny+fgFCw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg7mF-0000000Be9w-2MrR;
	Tue, 22 Dec 2026 21:52:11 +0000
Received: from mail-ot1-x332.google.com ([2607:f8b0:4864:20::332])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg7mD-0000000Be8U-07n8
	for ath11k@lists.infradead.org;
	Tue, 22 Dec 2026 21:52:10 +0000
Received: by mail-ot1-x332.google.com with SMTP id 46e09a7af769-8665b74fb4fso742181a34.3
        for <ath11k@lists.infradead.org>; Tue, 22 Dec 2026 13:52:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797976328; x=1798581128; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ER8HV3hnaCwZopHmSh+V6bm3Mk77tBRIe8oFSvalgG8=;
        b=VnTpYQomu9wG6LxvXEHX8qLIUDIB4O4JywckeUqHyzSrVdkRV1pmECHfzCNyMJiyOB
         UTUxF0K2yDV/Dv8vv2zaDTNGTE5dQrde2B2ONcvHS1ZQddRqUtCfEvw4iGNo1D8jPHqC
         IFUGB5GnQ9JnDqpwwbW4sRuozXKOuCsisKKSvGXG6J+MqB+wARokguKbF4IHTlDGDlQZ
         4qoLhUEBO45VQgDu5ogFVFDR3zhU6ObbNpriqYrWecV4sFF1uO7b70tVCTvnPiz2TcoK
         tPCtcQ/qgwAGYLse2+TgkIvPlqMrFSQ8GX8JNicgXFYc2Oi7szkLFRIxM3nvivP8gMcY
         SWgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797976328; x=1798581128;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ER8HV3hnaCwZopHmSh+V6bm3Mk77tBRIe8oFSvalgG8=;
        b=eIkD0D7Pd5JR2eVngecTVuxC+vXDgKfQiP76AuNAsaALuxd+Hyf3+vbFmof6M+FB5V
         FVg5ah6ze5gYTboP6OObrLdmzWRvcD2mgbcB0BZcITqw1rW2J9EQQgJ54gk3jNukpVk7
         IgMMlQ2yXb1KsoC9JU75QDH1aXfNeiOkWvPUmvLd/Bzi1gVi/C6XbiuSdMvyVcH022C5
         jJCeENLvSr7EsgU2M1/WP6Um4KYKoyi1zcoUZXPqhWqRmd/vUBMmNOo8CBt7V2Tir8sM
         0YtvCPxLEGkkjmFeOFtQIhiXiX7WwMzrpNVgj1JrDeNHU8cNqbLHcz2p+7jXQkFMDF5g
         zBRg==
X-Forwarded-Encrypted: i=1; AL+hErFtepA0VGt5RfwQtv4OnuMV+PP2LRrg+9P0f9CaFAt2nqigL3XG8mpFqKdgkgviwBxdhYyeoao=@lists.infradead.org
X-Gm-Message-State: AB4q+uFrCPo70U0ijdGN9/3pTn4/4bCywMl/qdVRXoPaVey5Gvk5Q4rm
	zV5BO9RqKlbsjKfby+lwpeLSdsdc5nsRKZzubifdZ50oY7Uc75W4lpCb
X-Gm-Gg: AZFdTZcKFMNdmfSyRh+1T/nL9X9UzRoqhwJqBCFXyH20KCw4SN/3rkGHaTweyHvYDbU
	5ADFthTzJ3Qhd1MOHo8aCoabesUKNSz3vdk55fhPM7WPlbdONpHYRtfFJePMr2ZbuZFCBAh7AF8
	aUHLTLhZM2AS+YWDBT8QRtEBG7vFN8iJcIG3037e09EtPjcSgoG+K1i3mj2cSJ57Mnf/yc7WeuV
	7JE76A8g0FYTmpDkQcQBLgHvFiqamFEb8eBME9mI+k4PgPWayY58ljbSwQDYGtdgQOpBkbhq9v9
	sVQDunF29GJVPaN5rg70rTAkCBlYSu19M8JUxjjF9FRICsK758Pb8rxu0/nVtfY74AZVSaOUhwn
	JTl8509MIAy6yQ4Jm+1kBhyyIHVoCQsLdAk8dc/jOmSFUFtFv3rVRrTNQMzjLfZcQLnNuTv0mMc
	jCmwJBewUoxKs4KC3tijl3bmgrbCJ/MmPj1M4z4g4P7Q5yX0gwL7zEemeX3QI+zin1fJrEwRz/3
	X2vJv+WeKfQszIrRMU69bb9nSjJq+fUeAFXO96Gcsve+k+f+6nmYct2vV+K76yz3UtQ55Yulgu/
	aunSctEtmNKaQ31cmvEaOiWy7HgwPrxuEECarIcNOeKAQu9RlTzMhnukPxaoxiFKf9TOI4DtvTf
	uC4PFNs8r3NjYGwi3/fQC+oOmQiJusG5KkljXT7o=
X-Received: by 2002:a05:6820:2a3:b0:71b:c097:e22a with SMTP id 006d021491bc7-73ac997e6b1mr2109351eaf.87.1797976327934;
        Tue, 22 Dec 2026 13:52:07 -0800 (PST)
Received: from Ai-Server.localdomain (131-193-35-125.cs.uic.edu. [131.193.35.125])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8664d1bfebcsm12440403a34.12.2026.12.22.13.52.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 13:52:07 -0800 (PST)
From: Luyao Bai <bailuyao1997@gmail.com>
To: Jeff Johnson <jjohnson@kernel.org>,
	Anilkumar Kolli <quic_akolli@quicinc.com>,
	Rajkumar Manoharan <rmanohar@codeaurora.org>,
	Govindaraj Saminathan <quic_gsamin@quicinc.com>,
	Shashidhar Lakkavalli <slakkavalli@datto.com>,
	Miles Hu <milehu@codeaurora.org>
Cc: Sven Eckelmann <sven@narfation.org>,
	Venkateswara Naralasetty <quic_vnaralas@quicinc.com>,
	Maharaja Kennadyrajan <quic_mkenna@quicinc.com>,
	Ganesh Sesetti <gseset@codeaurora.org>,
	linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH ath-next] wifi: ath11k: update unsupported bandwidth flags in reg rules
Date: Tue, 22 Dec 2026 21:52:04 +0000
Message-ID: <20261222215204.2693841-1-bailuyao1997@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_135209_076313_078A2C04 
X-CRM114-Status: GOOD (  15.06  )
X-Spam-Score: -1.9 (-)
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

The firmware regulatory event reports the maximum bandwidth allowed in
each band for the current country, and ath11k_reg_build_regd() puts
min(rule max_bw, band max_bw) into the rule's max_bandwidth. But the 5
GHz and 6 GHz rules are marked NL80211_RRF_AUTO_BW, and for such rules
cfg80211 (reg_get_max_bandwidth()) recomputes the bandwidth from the
span of contiguous rules and only limits it by the bandwidth flags of
the rule. ath11k sets those flags only from the flags of the individual
firmware rule (ath11k_map_fw_reg_flags()), never from the per-band
maximum, so that limit is lost for the AUTO_BW rules. The ath12k commit
below describes the effect for the Central African Republic (CF), where
the band maximum is 40 MHz but an interface could still use wider
channels; ath11k builds its rules the same way.

Map the band maximum to the matching unsupported bandwidth flags and
add them to the 2.4 GHz, 5 GHz and 6 GHz rules.

This is the ath11k counterpart of commit 2109e98503bc ("wifi: ath12k:
update unsupported bandwidth flags in reg rules").

This was found with a static analysis script. The hit was then checked
by an AI code review agent, and I confirmed it by reading the code.

Tested in QEMU with a test module that registers a self-managed wiphy
and passes the driver a regulatory event with a band maximum of 40 MHz.
Without this patch cfg80211 allows 80 MHz on all 25 and 160 MHz on 20 of
the 5 GHz channels. With this patch it allows neither. The 6 GHz rules
were not exercised.

Also build-tested: x86_64 allmodconfig with W=1 and sparse (C=1), no new
warnings.

Fixes: d5c65159f289 ("ath11k: driver for Qualcomm IEEE 802.11ax devices")
Signed-off-by: Luyao Bai <bailuyao1997@gmail.com>
---
 drivers/net/wireless/ath/ath11k/reg.c | 31 ++++++++++++++++++++++++---
 1 file changed, 28 insertions(+), 3 deletions(-)

The fix, this changelog and the test code were drafted with an AI coding
assistant and checked by a separate AI review pass; I reviewed the
analysis and the change before sending. The test code is not part of
this patch; I can send it if that is useful.

diff --git a/drivers/net/wireless/ath/ath11k/reg.c b/drivers/net/wireless/ath/ath11k/reg.c
index 1030e119fd90..04e8f3e56c1f 100644
--- a/drivers/net/wireless/ath/ath11k/reg.c
+++ b/drivers/net/wireless/ath/ath11k/reg.c
@@ -316,6 +316,29 @@ ath11k_map_fw_dfs_region(enum ath11k_dfs_region dfs_region)
 	}
 }
 
+static u32 ath11k_get_bw_reg_flags(u16 max_bw)
+{
+	switch (max_bw) {
+	case 20:
+		return NL80211_RRF_NO_HT40 |
+			NL80211_RRF_NO_80MHZ |
+			NL80211_RRF_NO_160MHZ |
+			NL80211_RRF_NO_320MHZ;
+	case 40:
+		return NL80211_RRF_NO_80MHZ |
+			NL80211_RRF_NO_160MHZ |
+			NL80211_RRF_NO_320MHZ;
+	case 80:
+		return NL80211_RRF_NO_160MHZ |
+			NL80211_RRF_NO_320MHZ;
+	case 160:
+		return NL80211_RRF_NO_320MHZ;
+	case 320:
+	default:
+		return 0;
+	}
+}
+
 static u32 ath11k_map_fw_reg_flags(u16 reg_flags)
 {
 	u32 flags = 0;
@@ -709,7 +732,7 @@ ath11k_reg_build_regd(struct ath11k_base *ab,
 			reg_rule = reg_info->reg_rules_2ghz_ptr + i;
 			max_bw = min_t(u16, reg_rule->max_bw,
 				       reg_info->max_bw_2ghz);
-			flags = 0;
+			flags = ath11k_get_bw_reg_flags(reg_info->max_bw_2ghz);
 		} else if (reg_info->num_5ghz_reg_rules &&
 			   (j < reg_info->num_5ghz_reg_rules)) {
 			reg_rule = reg_info->reg_rules_5ghz_ptr + j++;
@@ -722,12 +745,14 @@ ath11k_reg_build_regd(struct ath11k_base *ab,
 			 * BW correction if required and applies flags as
 			 * per other BW rule flags we pass from here
 			 */
-			flags = NL80211_RRF_AUTO_BW;
+			flags = NL80211_RRF_AUTO_BW |
+				ath11k_get_bw_reg_flags(reg_info->max_bw_5ghz);
 		} else if (reg_info->is_ext_reg_event && reg_6ghz_number &&
 			   k < reg_6ghz_number) {
 			reg_rule = reg_rule_6ghz + k++;
 			max_bw = min_t(u16, reg_rule->max_bw, max_bw_6ghz);
-			flags = NL80211_RRF_AUTO_BW;
+			flags = NL80211_RRF_AUTO_BW |
+				ath11k_get_bw_reg_flags(max_bw_6ghz);
 			if (reg_rule->psd_flag)
 				flags |= NL80211_RRF_PSD;
 		} else {

base-commit: 64d0b2eb8742862beb59c400a33fafcf924f1165
-- 
2.43.0


