Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B393606A690
	for <ath11k@archiver.kernel.org>; Wed, 23 Dec 2026 07:04:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GbBf8D0r;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=VsBu3xwW;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=COI9ePce;
	dkim=neutral header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Joqn1+6L
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=8CHLIkVANRm7pgh3m2sJZkv7+pGFajK8OrANyr4Ajlc=; b=GbBf8D0rc4weRD
	1vkkKkfOioZhP5nUzFUaQeNJCMLjwGA7TVwrOXwj0wksVENRo0ZX5Ljp8HXPQWnRvbDvYx4TcNZZp
	2weSMNVLGp21AutGFCeMtqeMUkmnoBz0Lu+C0ZTJ9PknIthobPL/ge8CSiKYZNq+QJvlqPWU3kDRR
	F9Hjo4Qzie1MCvasY5a+g4esbMWROZhWHAaYOceMmanKYW7EfYhCqy4dnZOUjXKNuJC0vM5JD4hgD
	S23Xlp8+IaC8cKmOmYCyFkWfaygsHtleMTBKRBQWk+lF4h2DUzZN+lbpOGVmikzMroyah7kpOT6GW
	lKiHFSJLJehgandTPzmA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgGOZ-0000000CfPp-02ff;
	Wed, 23 Dec 2026 07:04:19 +0000
Received: from casper.infradead.org ([2001:8b0:10b:1236::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgGOX-0000000CfOY-2A3c
	for ath11k@bombadil.infradead.org;
	Wed, 23 Dec 2026 07:04:17 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=8CHLIkVANRm7pgh3m2sJZkv7+pGFajK8OrANyr4Ajlc=; b=VsBu3xwW8OxF1zcGlGcx0I1i7P
	gfh9Hri6UB5AjdtHqQ88L75B85T7zzuPvwcXZL5cuyoHNjm/mCSBC77lDhLMu+IJ75uOA0gn2ml9U
	CtesqPBL1yIsT5S6l8XMx0nUMFnnm9hlpYCdLicCrYPQynw4IMCMQQOkVOh/as0Ej6Cz7yi4s8Hb6
	mEOFE4DQyf21NOfH2bmU4Ng0abYButXfYpEpWETdDow5RfMZigNPQiWTnjObuLfdb3fu7vvfsO8Qo
	4xISl96+yGvsfIkc/UDezE2fKKtjfeIMGuzrhUcpu0EExZfuHlKIcdtp6ZKgQIrefYFWqvGzDYMyt
	BpwjdQAA==;
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by casper.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgGOK-00000007Qt1-28TO
	for ath11k@lists.infradead.org;
	Wed, 23 Dec 2026 07:04:16 +0000
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN41PJd1646412
	for <ath11k@lists.infradead.org>; Wed, 23 Dec 2026 07:04:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=8CHLIkVANRm
	7pgh3m2sJZkv7+pGFajK8OrANyr4Ajlc=; b=COI9ePce9yHhW9EfFFcZeIz/Lj2
	O39cpAsTlygxPSfnADGbADqHIim/Dc6K06rpQVEyoI7+yawXz1cMMC6xVmhLVMtS
	WbboT9+BQPyYZIKJVDkhmIdb1Jz8/L9HWLnHuFDXU+MnbfFOy3xaYZoVe8EyZYVX
	MHB9jptTsY0jlgClEMJTMK7FlCBt2o9xsWOq0vuGASaRUuMosxhv7sqEw/PK2we9
	mxWqBI3KPXsyFlBO5zTEFn/epcYCWneZy7NGjq9/zKUzZ7m9wvf6+AR76F0maGo8
	599fA4+nwKO2Qq4DKBsLrFwe5U96A0Asfp4sQAnkaBzPyntD6gyFgyBAlQA==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqpww40mq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath11k@lists.infradead.org>; Wed, 23 Dec 2026 07:04:01 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f1426c0ee8so24712515ad.2
        for <ath11k@lists.infradead.org>; Tue, 22 Dec 2026 23:04:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798009440; x=1798614240; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8CHLIkVANRm7pgh3m2sJZkv7+pGFajK8OrANyr4Ajlc=;
        b=Joqn1+6L2klfnpwXDImvcnIdIsTzLt5SaNcUbS4c8Ldfk37hZV75LocTB0toSmOVGA
         nFjCxJzfyuXzAbXT6/4g/43cOgYyFzYkEWHv5V0mxxXExeH2vpr4bqo86qRkSDCJbvYI
         QYhrVKntDQvslzDrRcaKnQqtK/iHBL6tnSkeUlfjKgfzdQZTj+lXafmTGIn77OQSoSmp
         IPBaa6XE99AABOMs/JT4QcnlzlnaM+RprbmXwfzHp3uihxEchtRPpZpH7PBwjzDULOLB
         squARCgczU0/7arOnHz63NIYC3is9FJZJFsMU8ZK0MrDNbGmUWRRBP6IQSKh12tTBnHn
         L3rQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798009440; x=1798614240;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8CHLIkVANRm7pgh3m2sJZkv7+pGFajK8OrANyr4Ajlc=;
        b=PC4bQMOc2hizd2sVW/coBoMQxd3lZOVuDDXn97P+bRIel8TF5IBNB2ztb7Jnjcrcfp
         QkokdmvXiVyNJkholQ62N86pr+8uu6h8mr6zBgixPWSxTn+6XVuNbICoX2rDKshudiHA
         xMMNDnmLDYLiyCuQG18MTHduHUTUMNJCrEfwGe9uvjmZuzztkknkOgyo+9piDIZ/PXS0
         NX996Vjskh08ZvcxEqsxHoRtJxrlNJXNPR795UrvF8BQYidFj9EtAKImlF5CVW0Ctfik
         FKTpQ8S3QJLZCgCP15dn0Yy8TXeDgYpvH5VKcvCKQyp0fwPoW9isVVUo7PAu6ANrO99P
         Mlkg==
X-Forwarded-Encrypted: i=1; AL+hErGN+6mmyOVfNKtpiv/wg5mzS9oGBGYHU/0SLpMmPP3hRvr03NFJajo/N8UfK+3NrSzIOU0BlRk=@lists.infradead.org
X-Gm-Message-State: AB4q+uEbskvx9ZUTvGkHCUmleUAT+eXXwUoTQzHkjhlcFw50tSasZ69/
	0dY5POQ0Cy+jGHFFuWYc/xjrvMhmXjyH6f09Pjyw8K5uwjDTY/Z7/WgNds4DJQShYpEq8eFoZdr
	r8PYm0dq2pqANd5Oj01kb3a9mBipI8t1OVomWjE6FyvQcyiHdb/9cIXarVOh1v+g9
X-Gm-Gg: AZFdTZcAMDobYrGEJDVKf2rYiDMukJMvLu0zgCaFozBRIQVMEMVZfbgXmeaEiNs9bec
	SmzjCUbq8IatB0l+/uiai9bkzkLJXKXRtA0beVYtFpwP0IxewzdAXAxYHi99rkM/FROdrAfQzvT
	UkQso6acLkylXOFXQnQlcAGXZ21Gtk4UGiFs8lmBGVBsHjPT8t+DM4jGd1KAtbn8/BeKvHX9jsh
	b0sPBTllvzLs9ReTsxRe0ho+fdxlQCiA+I8V+j4pu1I84k3LtctkVnKIZJrxbxhBTy4dz3bJXfc
	h7jYsFy8r3sByiqRJD/CAr5Xii+IUzg7Tk4Vz92sojv5AnooTvrqjNHSmhdT3NLW3lN+2HGYB9x
	EtaLmTnVD4jX1hBhtya1L54pSVReRNCPI9lHsHzXKBajgMQPNDpDoKXb57GhpKWLaoiz5qV7buY
	MNmSvozZ7VoDEbCFCIF6cFPB2vL6JLIIZr1XuRXRNr4MOQugU=
X-Received: by 2002:a17:902:e80c:b0:2f6:ddc1:5056 with SMTP id d9443c01a7336-2f772144af7mr45866995ad.35.1798009440334;
        Tue, 22 Dec 2026 23:04:00 -0800 (PST)
X-Received: by 2002:a17:902:e80c:b0:2f6:ddc1:5056 with SMTP id d9443c01a7336-2f772144af7mr45866705ad.35.1798009439811;
        Tue, 22 Dec 2026 23:03:59 -0800 (PST)
Received: from hangtian-z2-2004.ap.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a1a0120sm85815605ad.2.2026.12.22.23.03.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 23:03:59 -0800 (PST)
From: Hangtian Zhu <hangtian.zhu@oss.qualcomm.com>
To: johannes@sipsolutions.net, jjohnson@kernel.org
Cc: linux-wireless@vger.kernel.org, ath11k@lists.infradead.org,
        linux-kernel@vger.kernel.org
Subject: [PATCH v2 7/7] wifi: ath11k: advertise DFS widths and opt in 2-channel AP combo
Date: Wed, 23 Dec 2026 15:03:39 +0800
Message-Id: <20261223070339.2177493-8-hangtian.zhu@oss.qualcomm.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261223070339.2177493-1-hangtian.zhu@oss.qualcomm.com>
References: <20261223070339.2177493-1-hangtian.zhu@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=PZxqFShd c=1 sm=1 tr=0 ts=6b2b7261 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=uVTqhnFW3QojRcGe5QoA:9 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-GUID: oerwhtZNsbHkMDIbnK-XUjaUpqXwXcoO
X-Proofpoint-ORIG-GUID: oerwhtZNsbHkMDIbnK-XUjaUpqXwXcoO
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAyNSBTYWx0ZWRfX4c0VXJlExSQE
 4AF4SDbYFJWs/3pJk9XBNNTVykgS+S9DZ6p95EJtE+8q9T2195mRakL7uF8evVTzFQoY2hcMxtX
 beG9nSB4HlyEpQxgXTZ0bLOTD2ZCR2Y=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAyNSBTYWx0ZWRfX3AcMq90Cn/8O
 lplLDbcmXRyXyBaov0OVkgNUorWxRYpQi3VoFGYkLmytzY0/ZAeFymFTnXUFFZ5sMmDN7vxB49B
 a4yk22dXjiC2S0HeXRjMxdVCSiRGTbtCP6K6tjwTyU0esbPhqZVEAXCnB1zxsKMh0c2Cq9LNq/V
 dcIknu86g4xfZ548TpoZBE0aOBQMb2a2sP1iVOR4HVGpnHp3rGnPvJL9s2q8Fm7XiDmwH0f2M5O
 gK6QcGduonvTSoYzLHXSeh1o6QpCIn3y37FrY5OMMNoEW6oczIiUt5YyZXCQqSwKu7C3X8cxiBS
 8T7ujurqWF6y0oNI9w2TiHg9wcIc9bJSSFCmjkMMLvmGIkhiZEayVg2RRPP4/trXKkHk4P/VbOB
 BC8rvVEfSG6i6B/+ID2OCnaMcs+ejQTs1qfV4boILqGaUfDJhVeGIZtMHcnFtPejx2bRdZuwhMh
 EFf1gyDDgq9S8xNdxDg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_02,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 priorityscore=1501 adultscore=0 clxscore=1015 malwarescore=0
 bulkscore=0 impostorscore=0 spamscore=0 lowpriorityscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230025
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_070404_761589_06B9A0A7 
X-CRM114-Status: GOOD (  11.06  )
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
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ath11k already exposes a two-channel AP interface combination on
hardware supporting dual concurrent stations. Per-channel CAC filtering,
channel-context radar routing and one-DFS-AP validation allow one DFS AP
to coexist with an AP on a different non-DFS channel.

Advertise radar_detect_widths for this combination and set
radar_detect_chan_limit_override so cfg80211/mac80211 registration
validation accepts the explicit opt-in.

Reuse radar_detect_widths from the single-channel combination to keep
the advertised DFS widths consistent without maintaining separate masks.

This opt-in applies to variants with support_dual_stations enabled:
qca6390 hw2.0, wcn6855 hw2.0, wcn6855 hw2.1, qca2066 hw2.1, and
qca6698aq hw2.1.

Tested-on: WCN6855 hw2.1 PCI WLAN.HSP.1.1-04866.5-QCAHSPSWPL_V1_V2_SILICONZ_IOE-1

Signed-off-by: Hangtian Zhu <hangtian.zhu@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath11k/mac.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/net/wireless/ath/ath11k/mac.c b/drivers/net/wireless/ath/ath11k/mac.c
index 293f89e48e2a..7338fdc157dd 100644
--- a/drivers/net/wireless/ath/ath11k/mac.c
+++ b/drivers/net/wireless/ath/ath11k/mac.c
@@ -10566,6 +10566,14 @@ static int ath11k_mac_setup_iface_combinations(struct ath11k *ar)
 		combinations[1].beacon_int_min_gcd = 100;
 		combinations[1].max_interfaces = ab->hw_params.num_vdevs;
 		combinations[1].num_different_channels = 2;
+		combinations[1].radar_detect_widths = combinations[0].radar_detect_widths;
+		/*
+		 * Opt in to DFS-capable multi-channel ifcomb validation.
+		 * This combo supports one DFS AP + one non-DFS AP concurrency;
+		 * runtime CAC/radar enforcement handles the single-detector
+		 * limitation.
+		 */
+		combinations[1].radar_detect_chan_limit_override = true;
 	}
 
 	if (p2p) {
-- 
2.25.1


