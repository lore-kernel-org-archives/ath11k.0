Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 555C6606A329
	for <ath11k@archiver.kernel.org>; Thu, 10 Dec 2026 02:08:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=h2yDrlkt;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JDsadXVy;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=X09eJkdX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=upW7ZDEMNIXiHz6cnv1qH84D4ow31qXbBcfQAwywt24=; b=h2yDrlkt+Kek8h
	feYkIxUmvl3Xisb+l7dRjk+rOYn/1d98hXVIsK11hzL9+U/qxrHpJhyzozS2dcCVXw7B7FYInbnEO
	O2WMBzqi+eS7iADxQNXahWZgPNL3DMHWEvWljb2snVfN/9SewkVSekhhWBYCxSW7O7OlfFOZqEQwx
	ZLj3Pb/aQLcOHUfL6mG4qnJVBMrJoBhWo7uacHqbX6ZnlP4XRydjemTET3kFGElfWrHAl38Iq83Zy
	1ML2WKwUSPXULBOxRLXs/A9On8QQ7gp47RFUYHzHo/uiuBZuH/g5xiN8f8Zm0DETKjVIZaOEiyOHA
	1j1sq/lqLeBZmC0kv3hg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbTaB-0000000DffX-44je;
	Thu, 10 Dec 2026 02:08:31 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbTa7-0000000DfdL-2bxx
	for ath11k@lists.infradead.org;
	Thu, 10 Dec 2026 02:08:29 +0000
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9LBIks708186
	for <ath11k@lists.infradead.org>; Thu, 10 Dec 2026 02:08:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	upW7ZDEMNIXiHz6cnv1qH84D4ow31qXbBcfQAwywt24=; b=JDsadXVye/cDOwoQ
	AAPXdYnjictfY1WFXqx1jCTEu/EHfmiCPFHHAG83vOwmZzXBbpHKignq+pXKBKD2
	VABtUfpLAINfNtFmgzSAUigxc5xAveiucl0idVv/p7UMmyCQVlXvlsEzRIHbgZsl
	UE0s/JZt5i72pu9o5+B8YqoCwph7y7UPOLkTsR6kn+6IFdmqvMkQdZ05yCPLtgHy
	bw5AAG4poOz+nkGTz1n2YeFF8kEreX0l9f+o1kX8TLN9393ndmRdnXGvfvEToiEt
	YoLyWOfuSI3d/i+/k3YvFXovF9EX3C0uNa22pjUwYxNsVWeqeY/OIxlhtXCCQNoF
	ufOJDg==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf591bgeb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath11k@lists.infradead.org>; Thu, 10 Dec 2026 02:08:27 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8e2f8d587a0so115510b3a.2
        for <ath11k@lists.infradead.org>; Wed, 09 Dec 2026 18:08:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796868506; x=1797473306; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=upW7ZDEMNIXiHz6cnv1qH84D4ow31qXbBcfQAwywt24=;
        b=X09eJkdX/GBQRH2MsE8MaUMsVnRfWCAkTr1nMoWL4uDa/LWEGNU/iuOfL21/eteVP1
         xklOCxQHfDjYR2nHGrtOVGciGKVSkXE6NEAUpjepiTnE+A5CUttQHCh5Kn/dorw05g+h
         d5anidQxLG2BNvMRyUh2wHU2VPRtC/Ss9Cm/5Kj05zoZ33r/FsGR4KJGn9if83Ki56up
         OMFOMEMBPmplK8cg9HRqln2dTmWDcQi4lurq2ptR+ltAFNTym2NF8lcxi5Zqdc5Q9nZO
         6IZENX682wgVTJsWr4FYry2CvG/oK03LVRTgNjNUp2oxitV0BGDfXe0V8g0dhSy7lYxB
         a13g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796868506; x=1797473306;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=upW7ZDEMNIXiHz6cnv1qH84D4ow31qXbBcfQAwywt24=;
        b=AhEu8O7TJyTJIdHS2La3s61hTapHKOdOJK4Y1AVm5FkGRupYKGOPj//2Xd+vrVJWfY
         99e3bWryyRG84sp48a3pXvaZi5V15lMMmfK2dX2XTJe1CtLRyZfIjcLekPlTcvH6pNuG
         hcElY+nHeQX06QDrfP4iAqvI8OXlZjU/LzIvg/37OAiMSGnKNGhCfCRBID4Y/EqOVylT
         QhKwNzqwMBVp4a+aSHDCs66cGxAdjT/mUqfb+2WAJPEoJWeZ48x/h/C2SIieC1qqfzMg
         x0ViqCutPY1/JV4nVO3HUVflX3miggWe/ExDpxZuFQxJpvrbt41OSns4IDS5K/L+GEVT
         C7vQ==
X-Forwarded-Encrypted: i=1; AL+hErEINeOcCpCiRw80+n7Nep9f+Qc6xsELnoF1XJjSTx6Q6o03lxcz7niRzuEeI0FgeE84FoEXT2I=@lists.infradead.org
X-Gm-Message-State: AB4q+uE0oJkrGQVPAV82kvFaAyraWvDw0EMQk52nMBZ+dfH3KWiWSrfH
	/DEg1k3KCgxez+Hggtb9XWEbH7bxCNrXapIkPF0ADsHoaEbV/4PgJ5B9yGQgh5qRSrjBa3dmJoA
	plhYgXKS+FybDddsePZcpCvQj6sR96TkYt2bCRWuo64S8zNVAgO0tGnKV1P2l5Q3X
X-Gm-Gg: AZFdTZflbmSgLEI1ihw7PWbjp1lr3qJo0cKL2kJr1E5uZtfaQbZnmRJGj5lSmuzJRcI
	3DoI1B8FSy9gARnIvK5jrxpKqm5ybsI3A20/surHeRpEhm8YMBZxVd6VYhU7Kllbpf+yP5QT8uY
	oREsK/v3WB5rS6GMJVPxBFV8IblEI7Vxn+UJZs61eE5WDgQ6LP8hb2+3Ib5nKgc9JJglldlCDFg
	0WxpwNQgZuJG1L4STV7L6hJ3+VzuUCIHno6cFflTcG9DjdyJqS+VVeTtHD1wly8oC9larY+2KKf
	ssFxnOLsOCBwnH3UW071lS1rXTs4y89LDNEavvbmFTNR56HHyx/hduudB4w0FWbqL2ryzS29kRi
	kRTsmDzcYXjZnllMKEwLXgC2pCSVyv/S5B/hjDZeZMc+D4nDTMF8urHpO7t7RMIuy4q1nmA5emH
	bWS5fpFnw9uyJm/jucrEk2No7uIlvH
X-Received: by 2002:a05:6a00:3492:b0:8e2:eb7:35b3 with SMTP id d2e1a72fcca58-8e4ff5deef6mr5092688b3a.28.1796868506341;
        Wed, 09 Dec 2026 18:08:26 -0800 (PST)
X-Received: by 2002:a05:6a00:3492:b0:8e2:eb7:35b3 with SMTP id d2e1a72fcca58-8e4ff5deef6mr5092675b3a.28.1796868505765;
        Wed, 09 Dec 2026 18:08:25 -0800 (PST)
Received: from [127.0.1.1] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4f88fcf10sm2752901b3a.4.2026.12.09.18.08.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 18:08:25 -0800 (PST)
From: Baochen Qiang <baochen.qiang@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 10:08:16 +0800
Subject: [PATCH ath-next v2 1/3] wifi: ath11k: factor out choosing and
 copying the regd to apply
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-ath11k-sync-regd-v2-1-6b9a4f6cabeb@oss.qualcomm.com>
References: <20261210-ath11k-sync-regd-v2-0-6b9a4f6cabeb@oss.qualcomm.com>
In-Reply-To: <20261210-ath11k-sync-regd-v2-0-6b9a4f6cabeb@oss.qualcomm.com>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org, ath11k@lists.infradead.org,
        Baochen Qiang <baochen.qiang@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Proofpoint-GUID: D43Zyoc01ppxu80bEZhVAvxpPE77lOES
X-Proofpoint-ORIG-GUID: D43Zyoc01ppxu80bEZhVAvxpPE77lOES
X-Authority-Analysis: v=2.4 cv=B4MsQ+tM c=1 sm=1 tr=0 ts=6b1a099b cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=Y6asGC4b2py-SxfbKbEA:9 a=QEXdDO2ut3YA:10
 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAwOCBTYWx0ZWRfX0wtJGO9B9utI
 YFhVLDa32llykJv4AxqIiKioEmx2MIh12/qY8ayYE8A8KI5kLkXKCAI0MoATh6d1kjDpD71Tcfi
 giRH8d5PBxbYvET42xSwwBEePJL6fao=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAwOCBTYWx0ZWRfX2b2KJiZZlX2c
 /oxQ5qt7rn3JSVAgC7xQTRUXOLfsA+8i0p4s6X/7/na0ssVEPaBxa7FlejLPVcWozYJzyuvcAzn
 TRwSNdVUTRv7Bec5TBBVaBzaOf9ndqvYS/3FMMB8xlVdr8bi84PfjBWpJAlfe6Al5w/82XBAD5V
 SdO72nSUBoZUUi+AgFG9c5+eQ783dz5qXDuWYmK1/GQKx8zYyK7qzGC+JzqkbZCrokx6TzQ+wmp
 iX7PBUi3djhYkW2QgmjPjxPZKWZFmSS7yq6x1Dvd8bRliSMGoAR/fLvofSa22ZdxAqlpS0g0i9o
 Wju8Rwlnb6hr13I6TBWTIidTqqOGf9t5nx/Xr5QxvZGhSZE1ooae/I8ud9je9+ypdN8oDtCM4hM
 7zosgL9feqDdfExm8pSZ7/YMG9SiZynqEt37jxgX60k4xPL9acsOHP0J6jT7VTHkSZ8a8+E6baa
 Nf8fgJNwIhRqkVDwgNA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 phishscore=0 adultscore=0 impostorscore=0
 spamscore=0 lowpriorityscore=0 malwarescore=0 clxscore=1015
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612100008
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_180827_785626_12BC6299 
X-CRM114-Status: GOOD (  20.54  )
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


