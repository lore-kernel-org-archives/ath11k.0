Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64D9B606A682
	for <ath11k@archiver.kernel.org>; Wed, 16 Dec 2026 05:27:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zpYmiDJn;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HYBy8bTE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XBroyQn6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=7VVQKWRvkJKHdneNiuqg6ufKEu7TkyL6SvI7FW+1E58=; b=zpYmiDJnepusIn
	b1JFfRbg2K3o7Excu287kk2myLH0eE5lUSSmZskb8NrEVJzmFvFI6Ioz3YwydesA8Ts5rKURBQBrr
	d1LDFuRoUQKi9p6/iNbl7vMRGzMJfs0BaVXzDzzdgbRXkZwQnHxsCK9IDIQfDR4+nxYal9MF9d15y
	IUrdDmj5Dyy8x62qgqxSj3zFc9T0Z8MNjtYQuEjjNq24yTox8wTh3Zp8MT0CVCafA27KGjPao6dGo
	IEGcBV3pSPwOHPorKmSNbI9RzEd2R9P4X8szSCKKnvGOgMDawYPEdF4uuTTnvAAVbDZz/cAi9fDI4
	g77/5wUC/jCAUMVXOXow==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdhY1-0000000CTtl-2XMD;
	Wed, 16 Dec 2026 05:27:29 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdhXz-0000000CTsY-1MTj
	for ath11k@lists.infradead.org;
	Wed, 16 Dec 2026 05:27:28 +0000
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG1bCii056336
	for <ath11k@lists.infradead.org>; Wed, 16 Dec 2026 05:27:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=7VVQKWRvkJK
	HdneNiuqg6ufKEu7TkyL6SvI7FW+1E58=; b=HYBy8bTEPgtPlIs577/J0e8FqPN
	Qh0sB6KqzVQklh8jkRGLSOoXckVtKU4AcoZcSfqEdePyKmx2a3hdSMtpdgZ20kM0
	iIiRNRFmXGTpv25MeJxqEQ4Wt9F4qVPncMFM7/kTu/OBw+VYI10RyJ0bFSSAstlV
	CiuT/LgO1MTbtl/Bs83aPg/Ohelc5GQCM7eqt62+nrdmBYKD4xRafoxbseseqWKU
	oJ/inUDZXJdvohTBx7sMedfnvo04XFHYTZcWSJy7mPVowZrZCcdIc889Vrx+Y7S2
	IaY3v0kvawQfB6VG6QHSYqrfnhKSF5P/m5wXc3k7VLxqVo+6v3AWOWBFZMQ==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbp59vny-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath11k@lists.infradead.org>; Wed, 16 Dec 2026 05:27:26 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f0578f1d51so21978975ad.3
        for <ath11k@lists.infradead.org>; Tue, 15 Dec 2026 21:27:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797398846; x=1798003646; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7VVQKWRvkJKHdneNiuqg6ufKEu7TkyL6SvI7FW+1E58=;
        b=XBroyQn6cAGm+Nw/AlEzyUm/zPc8Nd3ExSM5hvsajv2Omfq3C/78SD7zN4jhwuonMm
         G4WqAi6TxjdULyJb3PoNMSVH1CcH98VRKMidbImhLYSLv3e2zYsi/4bnU5iqITbDYLqN
         CswoziaMpIO/T50W9UwxT+JIFfiaF8NUOnQrIzU7JDT27aphFkuIryzJNtDZY1/toOQL
         herFW7ND+P+04N2ahgK5rpqrHyMjDWBi+qGTlVKhxICqbLMWGdOH7fCMt3KJ0ayx6gT8
         iyeOTCMGzjjpAiZTdn9fmmK3aYo8ULA6HDLmu5HcM7RJq9bG7U0kQm6W6AXawO8DAAf3
         VjjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797398846; x=1798003646;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7VVQKWRvkJKHdneNiuqg6ufKEu7TkyL6SvI7FW+1E58=;
        b=c18O2Te5lBSzWBbGMFLdOnNQH9ciGv/IjY+KbVWJblBI1L77DdYjkwX3OVYMLGauXi
         HGpJWd4bHPvjlfc7uxcNKVwCL7SV+hSRBGfieA64j9GeVKbahRrNGg0ucfz9W+hcuDz+
         1PjwBXJP5iuuaxQI81qU41p4UY1LeV7C9R4C2S7qOB6WripQygfWnxyPfDT92kSbhs0g
         ApU44jJl+yt1mBLTowP6lU+gu8BBqE6fsqLG0SE2zs8FAtuxdNU4DP+iAHH6eHulk5cN
         om3A91Lj96xk8mMEfE8NEXrecdMv+E0r59MDHlRpGb0AmTLmXZEwpZ4Bn/8se39Ue1H2
         jzxQ==
X-Forwarded-Encrypted: i=1; AL+hErHSY+Bt+3GW9URGMkRw6HkHY3qx7YjzSDhySamVcfJdpq6X1L7vu9wU9dqX+K9mRJpVURygXEI=@lists.infradead.org
X-Gm-Message-State: AB4q+uGb2uaMtuOUWwZe25owZUGkmSPyqjYbRRRlQVsxHDduJPEZ2z/4
	E9sPahExkwRhuJt/8MAjwOFm39gELEEjbeS2KO3BuB42U1Vft8e2b2R2PZoRp1zz0BhrMYAP2Ho
	ZhXevBACtGbNB+nZKXu3V45gRTtUT6tmmKWfzNP6AjwcUhMaTLBzZYvM9mOUuXURX
X-Gm-Gg: AZFdTZdPLIM2TT/lZzn784tgV7dDVlegqBu2iMZq3n3uzWPTcPYFFJStxz50ywfTVSX
	ciVRceJN8o4jh7tuslPLyF9yuJjgv3t46cqt0/GIQF9PA89wp50rUlMTan+qjQioQdzbhiZ1HGo
	qONzWerUT0/S0qW6kLBxp4nSXvNcIAXDgBaqze2HTEQHxbwkC5DCbpljGHwmC+M1KCTwYKVw7o0
	pAV2s/uCsj/Qad9KXZ/Qyx9SDI9IkdaaKTPuwxe2M3WCaLONf2dahx5HpgMJpZqSrJF6GmCyYBE
	WRFEf90KEEXVfO5wJscR60YxnwisFVYBHzF+uqtiK3c+W7lRaw/bCGydyb+u1hKSfm8kQ6le0/5
	xuZe0RHmhc3vQfsXLOoPpocIFV/jEE6hurtzqIuFJuydwtt8pD7t26NMo51UOBOJugWz0gXvVdc
	qphi5QnlA5atQTYXF1avXqwm7GrSxh2WTM5ocV9/RAxdEgFXU=
X-Received: by 2002:a05:6a20:7487:b0:426:33a3:b63c with SMTP id adf61e73a8af0-4285eae2963mr1340134637.17.1797398845786;
        Tue, 15 Dec 2026 21:27:25 -0800 (PST)
X-Received: by 2002:a05:6a20:7487:b0:426:33a3:b63c with SMTP id adf61e73a8af0-4285eae2963mr1340112637.17.1797398845199;
        Tue, 15 Dec 2026 21:27:25 -0800 (PST)
Received: from hangtian-z2-2004.ap.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3dae658d6sm1212708a12.9.2026.12.15.21.27.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 21:27:24 -0800 (PST)
From: Hangtian Zhu <hangtian.zhu@oss.qualcomm.com>
To: johannes@sipsolutions.net, jjohnson@kernel.org
Cc: linux-wireless@vger.kernel.org, ath11k@lists.infradead.org,
        linux-kernel@vger.kernel.org
Subject: [PATCH 1/7] wifi: cfg80211: gate DFS multi-channel combinations by opt-in
Date: Wed, 16 Dec 2026 13:27:12 +0800
Message-Id: <20261216052718.796129-2-hangtian.zhu@oss.qualcomm.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261216052718.796129-1-hangtian.zhu@oss.qualcomm.com>
References: <20261216052718.796129-1-hangtian.zhu@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAyMSBTYWx0ZWRfX5GIlH2gxywcw
 eUqhs2i+skAf+XEPTeyvfMn7tqui1Tm4WF3ywBd5Gfe9OenRWNpj1kutcjAlYJnWmo1vrE7+8/c
 siq2uZgCdto5vLG74kKl0hyIsQUtj18=
X-Proofpoint-GUID: AOpI5_7DQKbyqg03dV_NZMquuRMAh9p1
X-Proofpoint-ORIG-GUID: AOpI5_7DQKbyqg03dV_NZMquuRMAh9p1
X-Authority-Analysis: v=2.4 cv=PddqFShd c=1 sm=1 tr=0 ts=6b22213e cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=8o6kGE-dFhJBEltvZYcA:9 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAyMSBTYWx0ZWRfX5Udl1UvlKxyj
 oG8M7idpZddNEndtM9NR/556hSIEV76UMECZBKeLZvT8QBsaAIoAuFBxAgUz3HBWyMMTg+8uR/M
 bLEzZZa8rVwadmEtntxEBKdbEQfT76qxefvW5xzGScA7cXHn+wt1BfkrX4UetSEa6eCKNWYIFdY
 1uFQhytVqPKkTM0YKhiTEdqOBYXQKsePjTxfKmcSDjpzKOLSKZux+EzeM4iH6Hyze6hJfKbhvbN
 2X3OsOG8fJpZE2RdnyNdDN7ulD44M9+BbGHSyfyyGBW2lvs7NlvIu5+pwO/wRcgY9exHFstH8me
 L3HDeGC78E7I12ozNVOIUSd/AcfhB0pU6Rh1QHNUgecZmGO/JYdHVLR5LfpNIFtQkpGPe9aZLv3
 EEy8OIPuVnvNqSVDLcF+Y93iSRCyECJ+zDHQ6hN5KgzNE2VGy/dhYekBdyErAwcozpY9Hhmi1FE
 JKmFMloo04LckMB2lQg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 lowpriorityscore=0 bulkscore=0 suspectscore=0
 adultscore=0 spamscore=0 priorityscore=1501 impostorscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160021
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_212727_767237_53D2FED8 
X-CRM114-Status: GOOD (  15.44  )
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
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

wiphy_verify_iface_combinations() unconditionally rejects combinations
that advertise radar_detect_widths with num_different_channels > 1,
even when a driver intentionally supports multi-channel operation
involving DFS (for example, DFS + non-DFS AP). This blocks
registration of such valid combinations.

Add radar_detect_chan_limit_override to struct
ieee80211_iface_combination. Require it as an explicit opt-in before
allowing combinations with radar_detect_widths and
num_different_channels > 1 through registration validation, keeping
strict-by-default behavior for drivers that do not opt in.

Signed-off-by: Hangtian Zhu <hangtian.zhu@oss.qualcomm.com>
---
 include/net/cfg80211.h |  8 ++++++++
 net/wireless/core.c    | 10 ++++++----
 2 files changed, 14 insertions(+), 4 deletions(-)

diff --git a/include/net/cfg80211.h b/include/net/cfg80211.h
index 46ba0fb27b14..1a699df71381 100644
--- a/include/net/cfg80211.h
+++ b/include/net/cfg80211.h
@@ -5940,6 +5940,14 @@ struct ieee80211_iface_combination {
 	 */
 	u8 radar_detect_regions;
 
+	/**
+	 * @radar_detect_chan_limit_override:
+	 * skip the default validation that DFS-capable combinations are
+	 * limited to one channel. This does not imply concurrent radar
+	 * detection on multiple channels.
+	 */
+	bool radar_detect_chan_limit_override;
+
 	/**
 	 * @beacon_int_min_gcd:
 	 * This interface combination supports different beacon intervals.
diff --git a/net/wireless/core.c b/net/wireless/core.c
index f4153c249599..21213c3d2c6e 100644
--- a/net/wireless/core.c
+++ b/net/wireless/core.c
@@ -779,13 +779,15 @@ int wiphy_verify_iface_combinations(struct wiphy *wiphy,
 		if (WARN_ON(!c->num_different_channels))
 			return -EINVAL;
 
-		/* DFS only works on one channel. Avoid this check
-		 * for multi-radio global combination, since it hold
-		 * the capabilities of all radio combinations.
+		/*
+		 * DFS only works on one channel unless explicitly supported.
+		 * Avoid this check for multi-radio global combination, since it
+		 * holds the capabilities of all radio combinations.
 		 */
 		if (!combined_radio &&
 		    WARN_ON(c->radar_detect_widths &&
-			    c->num_different_channels > 1))
+			    c->num_different_channels > 1 &&
+			    !c->radar_detect_chan_limit_override))
 			return -EINVAL;
 
 		if (WARN_ON(!c->n_limits))
-- 
2.25.1


