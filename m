Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDC13606A339
	for <ath11k@archiver.kernel.org>; Wed,  9 Dec 2026 01:58:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=aEXzwsJ2;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=a6x2yULB;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HLf3/HvM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=upW7ZDEMNIXiHz6cnv1qH84D4ow31qXbBcfQAwywt24=; b=aEXzwsJ27uC5ih
	3gW/8WIKGGtiG2D2LguJxcovjxMtyEGXDHJrEKemMB9HCs7+KIB63mMEWmF//+YoZM06ihQMXeSRS
	oIXqSsZNncKP4YoT1F0CmI2gMiUh6TIwDhu69UKwyXtgR31AgNvf2se++KcrdHjy+f7PQr8z82Lpw
	GmZ4zsM2jkMh+sMqYYwY6laUHsfhV6nALYX1MGBaa+m5dfZz6k9xpJqHW6MeJK7BQ5b76NvqbmGeX
	WU3pCmU1FUL3/npFlQgmS7udZehff+bvbiXG4G8Bet4jhmnFxo4InP+VA37zpWSFprvj6okplyD2V
	zTnyC2a1qTeyTD9FE6IQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb6wb-0000000AhXm-0qBz;
	Wed, 09 Dec 2026 01:58:11 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb6wX-0000000AhWY-47wk
	for ath11k@lists.infradead.org;
	Wed, 09 Dec 2026 01:58:07 +0000
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8KkbSY3869584
	for <ath11k@lists.infradead.org>; Wed, 9 Dec 2026 01:58:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	upW7ZDEMNIXiHz6cnv1qH84D4ow31qXbBcfQAwywt24=; b=a6x2yULByd0Ll1Or
	JKiiWnVWO/6VDKNv+8IGRMDD9zc1Hrh6TeIMWXPEXJU7hasdswzbSwMEmqaiaeqn
	qn9vIl8e5+QQpuWlT2Dtr/1LsSYdilSLq82FWXJUfPY65iIxROfy2DQDtgw/xq6E
	/TLSYpgzHKO98fGuWOOyefurKF28lgVitIa40oisj7Y8QBwQPW6GyBxvV/1gTnnx
	TZNGOVzWYkNqk/SLD8Gc52RqbJO3KKi5nyOWgE/3KUqYS4MpZpyWSKdlm6SZyNcW
	grTKPjrZmWxPeddXU8W3CsICtslQevHTdzOfoPVzG1JQZ42vVCoCjAluojQNuI3q
	/pCm0w==
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jeqh19ca3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath11k@lists.infradead.org>; Wed, 09 Dec 2026 01:58:04 +0000 (GMT)
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-cdd77f53db5so194159a12.2
        for <ath11k@lists.infradead.org>; Tue, 08 Dec 2026 17:58:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796781484; x=1797386284; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=upW7ZDEMNIXiHz6cnv1qH84D4ow31qXbBcfQAwywt24=;
        b=HLf3/HvM99KR2oZoHYF08F0o7qF0yDrBO98Po/d0HjRaQqChOk3jbqSJrxslStwv5C
         DSwSMJzwXAzuo1tWykoAxI00wx0+Mb8+cuJfIYxA2+Tmvx4sPganv5L+NyF/HyeKoD6Y
         MfqEtViu7NBKX7m72UrEsd23syyY2O+9/SoqT+fnWoIQk5/wztCJ8FYSdzzqLxGnSxhf
         bZq0OXjFswOa5VwpvLitwSG7QzZl1jrrHvUevmtzkGIO9SlAfXVq0W/N58AV5SvdQGS4
         tX/11lLE6Q3McEHo47UceX+sDE51HrIMt5S45JQORQP5eWH0X4aUZ01JJ8Ht/8OjX9bR
         gcQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796781484; x=1797386284;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=upW7ZDEMNIXiHz6cnv1qH84D4ow31qXbBcfQAwywt24=;
        b=VZVq2vAWnB11/rNBHwNdjWGVPyOM6TU4IrJa+Qp0dSqqwDFiIs7B6XOvgyjisxgMZG
         wVKpzkxcijJV1G+vBgXYqNif0NE29sPz6KbcFq96F8nRNiY+0aMeDj1VzZV1avUsBcoV
         t6os4Bo13V3bfjZAqbJ93c1Wy4m9hUjgIfiQhfcZIMVWigQZfUMM3T3zRTZcxTavsCDB
         8vzpmWSeWhJ7srpffw96IqMcmttn++PmzjPUsW33wRHghH8MlPJRAsEbxZAiAr5vsFRh
         SSlkb2Pi4ACbO3pBoPmz++qiOcFKa1ey3MY3pKvt0by2+0naF95N99Gqq0+ROhKsRrTp
         Ufgg==
X-Forwarded-Encrypted: i=1; AL+hErFCj2U23NXDbnS52T+86N+R2yz+/MLwmwtGulY7sTncMUBym3ypIzxyFJBxD2WBrIVD26fMdOM=@lists.infradead.org
X-Gm-Message-State: AB4q+uGF7NCT/uMy3YIbhaOLg+I/UWeKfKlskCKETyFc7ERorOTGG3Y1
	C3cGMnxNGYq4/8kzTAvgYjJrYyKirkAUhrIeBo1g7mEgwOGw+EkKwh72KH8DdKMT7Su3LUMigpt
	Nl0sNwOM0nOlUcql6G20CHa0YgAHOiOH8RiugCbs8nXgTPlJML3Jf7iFNfXV+1TtkeevGA8IT
X-Gm-Gg: AZFdTZePxklStnTO+RdBXbcuhgSJa9JWXA2+OX7MoowV4of5i10FO5dbAK1BtfQGk8G
	IiK+1KumykyGM9GtEMbhNGZu5qQPB3nbf1Xh9LPkEAlBvxS1EOHP0VrkkugtMdqmx92k6f0NLwA
	GaXad3j2tH1Li13kdudvvpvChpz+J6HhEuOOMn4WD3UdNZzOPRy8+ph1Erf5+TuJRUy+fWuj3gD
	0mW1c/iyjnWD5A24Py1d3NsP747b5WD6qlZLucBvCGQ23jiEzN991EzHt2BNRigokeKspBjm1iO
	KEcNfU6Iyk6TqGur486gTQuGpiVyR8TbZtLHPaKaWnMF2bAGJOb4wuv2eFnI/ETIrmCEDD4xffi
	nrZMguzmDFI0AXkHMtuwohWJi+G4LiTe+lBkQCJspg08ypZgnhgaW2RsCBuE+IJ/G39qG+CZ8b6
	ZChlnxQsbmJST//mgrll7AxPbI+fDk
X-Received: by 2002:a17:902:d4c3:b0:2f0:3e48:8ce9 with SMTP id d9443c01a7336-2f42c575b82mr12858785ad.61.1796781483939;
        Tue, 08 Dec 2026 17:58:03 -0800 (PST)
X-Received: by 2002:a17:902:d4c3:b0:2f0:3e48:8ce9 with SMTP id d9443c01a7336-2f42c575b82mr12858565ad.61.1796781483469;
        Tue, 08 Dec 2026 17:58:03 -0800 (PST)
Received: from [127.0.1.1] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3c4e59sm5044035ad.30.2026.12.08.17.58.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 17:58:03 -0800 (PST)
From: Baochen Qiang <baochen.qiang@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 09:57:04 +0800
Subject: [PATCH ath-next 1/3] wifi: ath11k: factor out choosing and copying
 the regd to apply
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-ath11k-sync-regd-v1-1-c453e7e7bda4@oss.qualcomm.com>
References: <20261209-ath11k-sync-regd-v1-0-c453e7e7bda4@oss.qualcomm.com>
In-Reply-To: <20261209-ath11k-sync-regd-v1-0-c453e7e7bda4@oss.qualcomm.com>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org, ath11k@lists.infradead.org,
        Baochen Qiang <baochen.qiang@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Proofpoint-ORIG-GUID: WCIvXxwh2oeXR_GqZ3p5ABPaHPiXR4bz
X-Authority-Analysis: v=2.4 cv=Wc2Z+EhX c=1 sm=1 tr=0 ts=6b18b5ad cx=c_pps
 a=rz3CxIlbcmazkYymdCej/Q==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=Y6asGC4b2py-SxfbKbEA:9 a=QEXdDO2ut3YA:10
 a=bFCP_H2QrGi7Okbo017w:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAwNiBTYWx0ZWRfX9WVDb7grlGxy
 BwDVskZXRvdUxTMr9cE/+SIONrVSL+W3YGkTZkIGKHC2NgMoxST03FZil/MUpsSH+crouXAllwp
 ZBhKKLEOFcVWmMnLcPVPO3vY67aYfX5IwRsDwuW1sbj4w1EPbQPN1sgQXhOktQCkv/2yIJCPE1F
 NjXTkvWmezPd/3USww8xjkYqHSkdV9P75QPUMNlkh1v5FBi8aQZcJlaDXtg3HyHwwD9dIs4Vbca
 hMxA9LTkcRGuGYpJ+G/OzgW77iz77f91wK5mbnoEtw9jmajKeycyVLC/F3lnwpPxtXKrC/0Xdbv
 lPI1D1tlMDt2MaWcJO/CRovcjNdl2c/mVN0vmOpsGzGtdrrbMPyh40iNEd1B6XBBgd3WOBV02OH
 wRD7AvatDo9GHiiFgz5gs8F1IOjMEuONFP96UMA8uIETXcyHtZO0p4oNlVYaDz47RN74MolLQoA
 7OXD9ZmM0lSLBVqxvoQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAwNiBTYWx0ZWRfXz76uAUs47D5G
 ZwtD1rd7orlfMXeVtgthSIfjZVE5iyMUFjCRJ3PxJRGCmbG0JlbOozmFMcf9hMA7xoCIdXXfa6L
 xt3MYUZk9VEDcM2p6LRWNYMANYPG8X0=
X-Proofpoint-GUID: WCIvXxwh2oeXR_GqZ3p5ABPaHPiXR4bz
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_04,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 suspectscore=0 bulkscore=0 impostorscore=0
 lowpriorityscore=0 phishscore=0 adultscore=0 spamscore=0 clxscore=1015
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090006
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_175806_147183_F384A390 
X-CRM114-Status: GOOD (  20.74  )
X-Spam-Score: -2.8 (--)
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ath11k_regd_update() does everything in one function: it picks the regd
to apply, copies it and then hands the copy to cfg80211. This makes the
function long and hard to follow.

Move picking and copying the regd into ath11k_reg_dup_regd(), so that
ath11k_regd_update() only deals with handing the regd to cfg80211 and is
easier to read. While moving it, replace the manual copy with kmemdup().
The "!regd" check goes away as well: one of the three regds is always
picked, so regd is never NULL there.

Also rename ath11k_regd_update() to ath11k_reg_set_regd(), which says
what it does and matches the ath11k_reg_ prefix used in reg.c.

No functional change.

Tested-on: WCN6855 hw2.0 PCI WLAN.HSP.1.1-03125-QCAHSPSWPL_V1_V2_SILICONZ_LITE-3.6510.41

Signed-off-by: Baochen Qiang <baochen.qiang@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath11k/mac.c |  4 +-
 drivers/net/wireless/ath/ath11k/reg.c | 73 +++++++++++------------------------
 drivers/net/wireless/ath/ath11k/reg.h |  2 +-
 3 files changed, 25 insertions(+), 54 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/mac.c b/drivers/net/wireless/ath/ath11k/mac.c
index 04acd526a3ab..0ffb4a3b75f6 100644
--- a/drivers/net/wireless/ath/ath11k/mac.c
+++ b/drivers/net/wireless/ath/ath11k/mac.c
@@ -10650,9 +10650,9 @@ static int __ath11k_mac_register(struct ath11k *ar)
 		ar->hw->wiphy->sar_capa = ab->hw_params.bios_sar_capa;
 
 	/* Apply the regd received during initialization. */
-	ret = ath11k_regd_update(ar);
+	ret = ath11k_reg_set_regd(ar);
 	if (ret) {
-		ath11k_err(ar->ab, "ath11k regd update failed: %d\n", ret);
+		ath11k_err(ar->ab, "failed to set regdomain: %d\n", ret);
 		goto err_free_if_combs;
 	}
 
diff --git a/drivers/net/wireless/ath/ath11k/reg.c b/drivers/net/wireless/ath/ath11k/reg.c
index 1030e119fd90..3f3273c5c87e 100644
--- a/drivers/net/wireless/ath/ath11k/reg.c
+++ b/drivers/net/wireless/ath/ath11k/reg.c
@@ -223,71 +223,42 @@ int ath11k_reg_update_chan_list(struct ath11k *ar, bool wait)
 	return ret;
 }
 
-static void ath11k_copy_regd(struct ieee80211_regdomain *regd_orig,
-			     struct ieee80211_regdomain *regd_copy)
+static struct ieee80211_regdomain *ath11k_reg_dup_regd(struct ath11k *ar)
 {
-	u8 i;
-
-	/* The caller should have checked error conditions */
-	memcpy(regd_copy, regd_orig, sizeof(*regd_orig));
-
-	for (i = 0; i < regd_orig->n_reg_rules; i++)
-		memcpy(&regd_copy->reg_rules[i], &regd_orig->reg_rules[i],
-		       sizeof(struct ieee80211_reg_rule));
-}
-
-int ath11k_regd_update(struct ath11k *ar)
-{
-	struct ieee80211_regdomain *regd, *regd_copy = NULL;
-	int ret, regd_len, pdev_id;
-	struct ath11k_base *ab;
-
-	ab = ar->ab;
-	pdev_id = ar->pdev_idx;
+	const struct ieee80211_regdomain *regd;
+	struct ath11k_base *ab = ar->ab;
+	int pdev_id = ar->pdev_idx;
 
-	spin_lock_bh(&ab->base_lock);
+	guard(spinlock_bh)(&ab->base_lock);
 
-	/* Prefer the latest regd update over default if it's available */
 	if (ab->new_regd[pdev_id]) {
 		regd = ab->new_regd[pdev_id];
+	} else if (ab->default_regd[pdev_id]) {
+		regd = ab->default_regd[pdev_id];
 	} else {
-		/* Apply the regd received during init through
-		 * WMI_REG_CHAN_LIST_CC event. In case of failure to
-		 * receive the regd, initialize with a default world
-		 * regulatory.
-		 */
-		if (ab->default_regd[pdev_id]) {
-			regd = ab->default_regd[pdev_id];
-		} else {
-			ath11k_warn(ab,
-				    "failed to receive default regd during init\n");
-			regd = (struct ieee80211_regdomain *)&ath11k_world_regd;
-		}
+		ath11k_warn(ab, "failed to receive default regd during init\n");
+		regd = &ath11k_world_regd;
 	}
 
-	if (!regd) {
-		ret = -EINVAL;
-		spin_unlock_bh(&ab->base_lock);
-		goto err;
-	}
-
-	regd_len = sizeof(*regd) + (regd->n_reg_rules *
-		sizeof(struct ieee80211_reg_rule));
-
-	regd_copy = kzalloc(regd_len, GFP_ATOMIC);
-	if (regd_copy)
-		ath11k_copy_regd(regd, regd_copy);
+	return kmemdup(regd, struct_size(regd, reg_rules, regd->n_reg_rules),
+		       GFP_ATOMIC);
+}
 
-	spin_unlock_bh(&ab->base_lock);
+int ath11k_reg_set_regd(struct ath11k *ar)
+{
+	struct ieee80211_regdomain *regd;
+	struct ath11k_base *ab = ar->ab;
+	int ret;
 
-	if (!regd_copy) {
+	regd = ath11k_reg_dup_regd(ar);
+	if (!regd) {
 		ret = -ENOMEM;
 		goto err;
 	}
 
-	ret = regulatory_set_wiphy_regd(ar->hw->wiphy, regd_copy);
+	ret = regulatory_set_wiphy_regd(ar->hw->wiphy, regd);
 
-	kfree(regd_copy);
+	kfree(regd);
 
 	if (ret)
 		goto err;
@@ -1007,7 +978,7 @@ void ath11k_regd_update_work(struct work_struct *work)
 					 regd_update_work);
 	int ret;
 
-	ret = ath11k_regd_update(ar);
+	ret = ath11k_reg_set_regd(ar);
 	if (ret) {
 		/* Firmware has already moved to the new regd. We need
 		 * to maintain channel consistency across FW, Host driver
diff --git a/drivers/net/wireless/ath/ath11k/reg.h b/drivers/net/wireless/ath/ath11k/reg.h
index fed9bedc52ef..e3c8d3824130 100644
--- a/drivers/net/wireless/ath/ath11k/reg.h
+++ b/drivers/net/wireless/ath/ath11k/reg.h
@@ -39,7 +39,7 @@ ath11k_reg_build_regd(struct ath11k_base *ab,
 		      struct cur_regulatory_info *reg_info, bool intersect,
 		      enum wmi_vdev_type vdev_type,
 		      enum ieee80211_ap_reg_power power_type);
-int ath11k_regd_update(struct ath11k *ar);
+int ath11k_reg_set_regd(struct ath11k *ar);
 int ath11k_reg_update_chan_list(struct ath11k *ar, bool wait);
 enum wmi_reg_6ghz_ap_type
 ath11k_reg_ap_pwr_convert(enum ieee80211_ap_reg_power power_type);

-- 
2.25.1


