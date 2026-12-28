Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE74060A381E
	for <ath11k@archiver.kernel.org>; Mon, 28 Dec 2026 13:15:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=c9TpNBb7;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=KcD3y/Tc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=y5Mz4YdxZYQWYxWb9PnshIUdL9GuwyIvbzsaXdrfQKQ=; b=c9TpNBb7Pa+JTt
	ex5kFEvvrSPbhqp+iYNBSj40Gc58gsG9vIPKlSioSGrkkIS+E0QJwwah7FEIxgQVYzpgtpTwT6P7d
	DHKVIcBcnG1zOTOILlhdcxU4tQGG5n52/CP5BH7iwxjnf3Dd1aAMC4M7okq3o/l9d9KReY1menspM
	PTXO3v7wRI/aMWHUjP0grecOAQZLZ9c04n7WHrcHq9cSDMby8cgO5W8qHHhxEnx3QC4VvKLmpK9Gx
	VL8nwAaxilZSiofO8vsQXaczix5jBtnrVkoqBKEpHZ3TqrBtq7zMBQ2arz0Pgc7l6yoUqGuJ2HBzJ
	EAP0yFYYzJArL6JQhqkw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiAZt-00000002Jpk-25Sm;
	Mon, 28 Dec 2026 13:15:53 +0000
Received: from mail-ej1-x633.google.com ([2a00:1450:4864:20::633])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiAZl-00000002JRy-1ojt
	for ath11k@lists.infradead.org;
	Mon, 28 Dec 2026 13:15:48 +0000
Received: by mail-ej1-x633.google.com with SMTP id a640c23a62f3a-c56ac34384bso768489766b.0
        for <ath11k@lists.infradead.org>; Mon, 28 Dec 2026 05:15:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798463743; x=1799068543; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=y5Mz4YdxZYQWYxWb9PnshIUdL9GuwyIvbzsaXdrfQKQ=;
        b=KcD3y/TcwacvtjI3UlXSsqAYovDsHtvb4KEy7dvKXR0pb/Mz1M2zvCjKFNJS5cjOqN
         jyfmhYF/THfCpwS4FE5VTpEC+gNjkHfzI3HisEV3cHtrbShb19qITJYQClkDttcdB2U1
         QqkKkxji2DWotaYFUWPUU4huLuvN6zXw2faLZLx/18uZo6Ff8gbpbxngATR6c4+hwDaR
         v2y4GhMawyalOUn/PD6GT/HFht+qtAt6SWLLSlUP4MMSRhu2uiCLQwmv5v/BSqLyLW2g
         GDrlXElOrhoVumdsjFTvuDHYcqrfrJ/IaqkKuNt7OYIMh/8qKBwb9x+NtjoQCdDyIrF0
         EqlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798463743; x=1799068543;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=y5Mz4YdxZYQWYxWb9PnshIUdL9GuwyIvbzsaXdrfQKQ=;
        b=1aZxc1NMsRSBtMdolQX0RFdzYdtZDjpZ/h6gtbW8dwfknD7SKK5P0/KHUCAZ6YXL6k
         3L/XB/B3GKyUQQpIPnibjC3ZXaD/0ZZObM7wmiGLIZTJHwgMTGS6sWEmHGm0xjNv7DGn
         rQMIcvPYUBMfK3c4/tf01bBbJqfv8A5wLYg9dkt3Xr8D1fxg8HBf5Vtbf6uoLGOUNcW5
         TwwoTze6HCXaBSZ31VxLFsJAYeip9J2A/kFzkAannZ5H26iRfQhqCdR74px8iRcQjrIn
         Le0V2kaU9Hqg89BT0ZcOoawoMSLp15EcC81biP9+VZO1lcB2VkHqySkvUKzSJRAcKo3E
         8GcA==
X-Forwarded-Encrypted: i=1; AL+hErFsngsbt1AT/ThV6YlY2F/nj09sM0xPLCt7x5h7lLxKk9/4+REPkDtluVBnn/fOrt93JTK/81w=@lists.infradead.org
X-Gm-Message-State: AB4q+uH2+csfziWMEKd+rjACzDO3pCXJZoW+zs7RWuqa1Zl7nF1Gk0YJ
	Ey7Op3Fi2v9ecq4JNssTZCmqwyS1uta7xnsHJo/mSoBpjiKgKmed2/JpAiOkUGZCOA==
X-Gm-Gg: AZFdTZckFm/Zsk8lms7vFvVIBX1ohHvijqwtWJmnFr1lyOdqFKVfntuRknvWS8Ibv9I
	MMStENBcJfadb/KPIEomBEfWF7QlQonpOEyRzBVwRmU2jOX7TRyKrQBKKeJ+wRtsapF2kNZ15CM
	2X+jISiM+zibP9Nzj0m8bk9y9UEjB+61qzj7ka4PlH6SRKB0bkKbUj9hPmPQ1HdGkNe3ns3ZF1y
	GuScH4vlzG4JomdJzuccIhHzeotLLF3AEQwZOcmqzhMEThw2dU7XYL6uEnUIR5BALWC9lKU8OXY
	ET0jUKmsPHizjECVtZvRhNyI28dQIoYq3QqGArd3leXvH6+Hn5KZEQWTPQUcS4W6TBCc84f7kqK
	KyYO0eQa0zmmH5viKdHbxq2Gdo3obpcQ9oXiKCPd0jOcN7FVE3kYhqpmhdvGEst/kWd4LDEENvv
	4qGKyvCJBoW0rCKjRfPrSboXaTAU3My5ntAgYDPonuCYoJE9hhZTisqlQhEx8bIPMvlDDMUxamL
	PZYF4GGmRQG6FPY1hmnPL13fz89sEH44inbGRW5YL+tUueTW1S+IzgnQv1pytEVQvAFAFcKYnlz
	I7tUit8UgOPtSC21wtqrgB9b8eclVsjMJv/rBM1xkOW8K8HwMZH0qXL5XCaQLx2rrmDiIUHLoNo
	kXpilFmMCXb3p/e3yCXXdQFsQUCKjUpZik8VmwL1yAZopyfSLzVN4+o3+iyaEfxeTtjS0bcGk47
	NxbnDAc6DmWbxEZ1CwJnNtZtBlqhGzAtCqckgesnE0XPQpOOZPK4w9wneUSJY56Kyn7FIQytp/R
	t2NyPYoihADLFvsa1ku07zyrYJ1O0NBpbQO0gecC0MA9pYD4pXpjiBYMCCHljwx/gAlCCfaLG41
	/2nZkAtUKjMjdKxo65Rsdh0UmUKm5MMdYp6UEe/btpT7MJhlWQiHtPWKUSlXNMc=
X-Received: by 2002:a17:907:96a7:b0:c56:b7ff:10a8 with SMTP id a640c23a62f3a-c59ea931b01mr1262797866b.41.1798463743262;
        Mon, 28 Dec 2026 05:15:43 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (pd9513ab7.dip0.t-ipconnect.de. [217.81.58.183])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a440027sm784844066b.1.2026.12.28.05.15.42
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
Subject: [PATCH ath-next 10/12] wifi: ath11k: keep the SAR table over a restart
Date: Mon, 28 Dec 2026 14:15:30 +0100
Message-ID: <5f71ce4e3542ac3a860c5de1f22798ce379abeba.1798033252.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798033252.git.julius@bairaktaris.de>
References: <cover.1798033252.git.julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_051545_580976_27404CB7 
X-CRM114-Status: GOOD (  16.63  )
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

User space sets the SAR limits of the device once. The driver passes
them to the firmware and does not keep them, and mac80211 does not
repeat them. After a firmware restart the device transmits without the
limits, until user space happens to set them again.

Keep the table and send it whenever the radio starts, as ath10k does
with its SAR limits. The start fails if the firmware does not take the
table.

Fixes: 652f69ed9c1b ("ath11k: Add support for SAR")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/core.h |  3 ++
 drivers/net/wireless/ath/ath11k/mac.c  | 47 +++++++++++++++++---------
 2 files changed, 34 insertions(+), 16 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/core.h b/drivers/net/wireless/ath/ath11k/core.h
index e6490635cad53..ea673d0c81582 100644
--- a/drivers/net/wireless/ath/ath11k/core.h
+++ b/drivers/net/wireless/ath/ath11k/core.h
@@ -729,6 +729,9 @@ struct ath11k {
 	/* pdev_idx starts from 0 whereas pdev->pdev_id starts with 1 */
 	u8 pdev_idx;
 	u8 lmac_id;
+	/* the table user space has set, protected by conf_mutex */
+	u8 bios_sar_tbl[BIOS_SAR_TABLE_LEN];
+	bool has_bios_sar;
 
 	struct completion peer_assoc_done;
 	struct completion peer_delete_done;
diff --git a/drivers/net/wireless/ath/ath11k/mac.c b/drivers/net/wireless/ath/ath11k/mac.c
index 9d1e15aa6c876..be9a59071c6bc 100644
--- a/drivers/net/wireless/ath/ath11k/mac.c
+++ b/drivers/net/wireless/ath/ath11k/mac.c
@@ -6665,6 +6665,25 @@ static void ath11k_mac_wait_reconfigure(struct ath11k_base *ab)
 				    ATH11K_RECONFIGURE_TIMEOUT_HZ);
 }
 
+static int ath11k_mac_send_bios_sar(struct ath11k *ar, const u8 *sar_tbl)
+{
+	int ret;
+
+	lockdep_assert_held(&ar->conf_mutex);
+
+	ret = ath11k_wmi_pdev_set_bios_geo_table_param(ar);
+	if (ret) {
+		ath11k_warn(ar->ab, "failed to set geo table: %d\n", ret);
+		return ret;
+	}
+
+	ret = ath11k_wmi_pdev_set_bios_sar_table_param(ar, sar_tbl);
+	if (ret)
+		ath11k_warn(ar->ab, "failed to set sar power: %d\n", ret);
+
+	return ret;
+}
+
 static int ath11k_mac_op_start(struct ieee80211_hw *hw)
 {
 	struct ath11k *ar = hw->priv;
@@ -6750,6 +6769,13 @@ static int ath11k_mac_op_start(struct ieee80211_hw *hw)
 		goto err;
 	}
 
+	/* the firmware may have been restarted and must not exceed the limits */
+	if (ar->has_bios_sar) {
+		ret = ath11k_mac_send_bios_sar(ar, ar->bios_sar_tbl);
+		if (ret)
+			goto err;
+	}
+
 	__ath11k_set_antenna(ar, ar->cfg_tx_chainmask, ar->cfg_rx_chainmask);
 
 	/* TODO: Do we need to enable ANI? */
@@ -9690,8 +9716,8 @@ static int ath11k_mac_op_set_bios_sar_specs(struct ieee80211_hw *hw,
 {
 	struct ath11k *ar = hw->priv;
 	const struct cfg80211_sar_sub_specs *sspec;
+	u8 sar_tbl[BIOS_SAR_TABLE_LEN] = {};
 	int ret, index;
-	u8 *sar_tbl;
 	u32 i;
 
 	if (!sar || sar->type != NL80211_SAR_TYPE_POWER ||
@@ -9706,18 +9732,6 @@ static int ath11k_mac_op_set_bios_sar_specs(struct ieee80211_hw *hw,
 		goto exit;
 	}
 
-	ret = ath11k_wmi_pdev_set_bios_geo_table_param(ar);
-	if (ret) {
-		ath11k_warn(ar->ab, "failed to set geo table: %d\n", ret);
-		goto exit;
-	}
-
-	sar_tbl = kzalloc(BIOS_SAR_TABLE_LEN, GFP_KERNEL);
-	if (!sar_tbl) {
-		ret = -ENOMEM;
-		goto exit;
-	}
-
 	sspec = sar->sub_specs;
 	for (i = 0; i < sar->num_sub_specs; i++) {
 		if (sspec->freq_range_index >= (BIOS_SAR_TABLE_LEN >> 1)) {
@@ -9735,11 +9749,12 @@ static int ath11k_mac_op_set_bios_sar_specs(struct ieee80211_hw *hw,
 		sspec++;
 	}
 
-	ret = ath11k_wmi_pdev_set_bios_sar_table_param(ar, sar_tbl);
+	ret = ath11k_mac_send_bios_sar(ar, sar_tbl);
 	if (ret)
-		ath11k_warn(ar->ab, "failed to set sar power: %d", ret);
+		goto exit;
 
-	kfree(sar_tbl);
+	memcpy(ar->bios_sar_tbl, sar_tbl, sizeof(sar_tbl));
+	ar->has_bios_sar = true;
 exit:
 	mutex_unlock(&ar->conf_mutex);
 
-- 
2.53.0


