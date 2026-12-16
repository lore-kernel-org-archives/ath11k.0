Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7490606A322
	for <ath11k@archiver.kernel.org>; Wed, 16 Dec 2026 05:27:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=n0VyYRXN;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hcF0MYKJ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LHxByU3l
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=8CHLIkVANRm7pgh3m2sJZkv7+pGFajK8OrANyr4Ajlc=; b=n0VyYRXNfb2lpk
	v5FYME0KL9/BR01eNxVCvAyC1HMduJAJxr9xQIMcHpdY8zn3oLp1bXSjLdOoi9H4NiKbRF6G2YVYi
	0k9YV7lg2kdpCRsTOf7XNMnDD3AcygiFWiUNi+iiOiz7Fu+RqmaYW1Y3cqSPSp5rt1KlZFeWe7BfI
	EepTub/5JPbZwLM0VEFSG9CtN/PkJ4KUbOLHP2vtqHJVM9XdTBkBWVHbhA9v5SZ8t2fJOpXkJSAxh
	0U9myDOFOzIzO9PaZjHEBLn5YYc/EM3rK7tnmm1MEXYj3XimvN83yTxp+T3rMhuQ6F/hQpU530hpw
	ijQZM//HFnbX5rPMnNUg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdhYP-0000000CUJT-1Tsv;
	Wed, 16 Dec 2026 05:27:53 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdhYD-0000000CU6G-3rMT
	for ath11k@lists.infradead.org;
	Wed, 16 Dec 2026 05:27:51 +0000
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG1bKBM088293
	for <ath11k@lists.infradead.org>; Wed, 16 Dec 2026 05:27:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=8CHLIkVANRm
	7pgh3m2sJZkv7+pGFajK8OrANyr4Ajlc=; b=hcF0MYKJCO3beqToUiQX9KkKwGV
	pY7PjbIx8vuKZg6uXBna5zcxuMgxY/Gy1SBl7awvEKHPMrHWKmpq5mY6LM2SbnMV
	8na8Ne5b93uoTceoSDY02E9OnezLHv8fQ/R4rJeeA40ZGczZCd6hlNnnvo4A3zZQ
	l3y4fY0m8kzwe+UtOaHzk9FD1npYKOgrRkYE0GrvlENK2YTXqH3a++vsubru9sRK
	VzSv1xt1uBH54d78ynCiN9zOERZk8A1N3FRIjm59tG2fCX7DUr6K23QmWkHW0fpC
	aJUot5//R6LeA58/8NVeFTaOwyHz4Cp3AMtmKfaXH6hikL64EzyQFTDvf5g==
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbqvhxgu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath11k@lists.infradead.org>; Wed, 16 Dec 2026 05:27:40 +0000 (GMT)
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-ce1ba3fb3d7so896640a12.0
        for <ath11k@lists.infradead.org>; Tue, 15 Dec 2026 21:27:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797398860; x=1798003660; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8CHLIkVANRm7pgh3m2sJZkv7+pGFajK8OrANyr4Ajlc=;
        b=LHxByU3lre0RrTTofSBBNaucdbi9jMvlLRgG8WPw0ZJOqeIL/7TAHfTzaajW0/Ho++
         c4wP168IpOPpczpNORnGHd4Arvm1/XCa/cCX8ZJ0HQA7Sq4SRydDRGJQLxm6LnHI/2XS
         8m/gt2B8JH7WP9qIZN0ptfRAPv7hNp1Jm3La3YgIzb8twJHsAmldFqhj81VAl5O7TI9u
         A5FnTstxeOzL9SpaU9+BKS2nqQIEAZTimGAwD7+K86c1sOeJ2+Kpr4otQETjaMSxyWvU
         8MDSXMxrasTIB9IE86Vrc4Adpe+9YuZjxbVI1NX+nSVH4W41MmVXEMiLvE6TZdPj1/ex
         k9eQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797398860; x=1798003660;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8CHLIkVANRm7pgh3m2sJZkv7+pGFajK8OrANyr4Ajlc=;
        b=f3nMVkpIUqbhdRiIPL1DfUqRv7xaW/LCxvhD9j5M+uyXYXUlMs6FhcLkwlWKciF9dT
         Mbqmi3l60T7gx1FRlrKkRirsz76csLqyYGedYIffyQbf6hQS2XetmBvgDECpl2/7khzI
         0AsFWU1fTmR/s5NmctbmiF1DQlf8XjbrQdn3FW0qOJEtXtJ2GgWIzSG2zUDYc1U31VVV
         9FazCW9v+pqhhyWVOQMjFWLHy7Ou8lWEAfV7pqViC/fWTZZBs/ZuWiBsMtDjel8/+O6D
         L8WcIz6M9+6wAwOL4+6Nn5HuwfyCkoeYEoDFHwOyFozxdA1clzBhYGHOR+Cq2i0FuODi
         Eq5A==
X-Forwarded-Encrypted: i=1; AL+hErFKdRc9MmTfbRGEqwdRTZyvUwjMTSYuw66N7wbfn8022UwvKlbWmFLL8ZfdM2MokDA6cq7S+GM=@lists.infradead.org
X-Gm-Message-State: AB4q+uF+nrFi77VPFbUBdkMRE4+7gfMj55h0BP30s6R0hUDV2BlIbvl2
	GR2QEInMuiIo0fRA4fdhsTfMfAZJbaO1ohGQiKQJdLOjcCM1V6yJuVe5knmADXD4TdpzxvCDDfA
	AcyCRbmdQPwHA5HDvl9/Em3sHzn6VuJ4wnwnfPrpKsYbLvbfbBIl+kprzZcTP1y4r
X-Gm-Gg: AZFdTZfccl+Jxr4TgUqr5C9HKKqXfbNRLubBuDqatrYcq5+VLjfa35yjWJlhV5A8fQi
	ZWtLZaZQEOaxejRWkmGZsjnX+eKF61lzhspgV9qjLcqcwkI5kPBhOj/14WGwS45Kfb2GXOcQgN2
	bBhMFK/6pBnS7lUYA/Hlo3oXjA86YRbR5ftJiXNkdXN6kO7d0RNKNtc8X/nRSza4kCxZeNlHuhp
	z0/z1+u5QqO/Lq7DLxcQCJXyHSF90gofYOOep0tL4+pLPzNOmrt6k2AtFBvXt2wFfC6GwQcaLPw
	QDh8BSxCPUm6vdIUlQluSFRpnZunBTUaan1Awo9V+xQwa7eanpklLRQnQHZ84H/PqhSxAMI01+3
	H5ZCnv9mMFmHbHlDA/udM+hQSk7EAXSYFXcP1ndcC56PR98iT3YzCsL27v7GAvq5LtvDsOy5i2y
	+BJ1JcqAY+UXKWQpwHwkzhrMbFRIec7F3UAQ4BPWwQhgG9OK8=
X-Received: by 2002:a05:6a21:6104:b0:3de:5abb:ac8e with SMTP id adf61e73a8af0-42860bb9af7mr1190297637.69.1797398859732;
        Tue, 15 Dec 2026 21:27:39 -0800 (PST)
X-Received: by 2002:a05:6a21:6104:b0:3de:5abb:ac8e with SMTP id adf61e73a8af0-42860bb9af7mr1190278637.69.1797398859138;
        Tue, 15 Dec 2026 21:27:39 -0800 (PST)
Received: from hangtian-z2-2004.ap.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3dae658d6sm1212708a12.9.2026.12.15.21.27.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 21:27:38 -0800 (PST)
From: Hangtian Zhu <hangtian.zhu@oss.qualcomm.com>
To: johannes@sipsolutions.net, jjohnson@kernel.org
Cc: linux-wireless@vger.kernel.org, ath11k@lists.infradead.org,
        linux-kernel@vger.kernel.org
Subject: [PATCH 7/7] wifi: ath11k: advertise DFS widths and opt in 2-channel AP combo
Date: Wed, 16 Dec 2026 13:27:18 +0800
Message-Id: <20261216052718.796129-8-hangtian.zhu@oss.qualcomm.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261216052718.796129-1-hangtian.zhu@oss.qualcomm.com>
References: <20261216052718.796129-1-hangtian.zhu@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAyMSBTYWx0ZWRfX43eEbtzhDZsV
 gUTbdOkCMNtoR+XWlMVwopx+fzKmSortldILtqNzQWPEQpgjf4+TsBoJlQwdZXTDUHr3nXp+R3B
 ndKo+kltTD+7cd4r16GLzaMjzAEHsNc=
X-Authority-Analysis: v=2.4 cv=bb3+w+PB c=1 sm=1 tr=0 ts=6b22214c cx=c_pps
 a=Oh5Dbbf/trHjhBongsHeRQ==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=uVTqhnFW3QojRcGe5QoA:9 a=_Vgx9l1VpLgwpw_dHYaR:22
X-Proofpoint-ORIG-GUID: pt-SrRnK8aVsbANbvjp2D-lgx5_dIv-M
X-Proofpoint-GUID: pt-SrRnK8aVsbANbvjp2D-lgx5_dIv-M
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAyMSBTYWx0ZWRfX7S6jxwBaw+rs
 vihhILchkRlqbaIHmKOgU1f2YOSXNj3giFqJWuIDbm6lliFrUf7y9UdjesSvEX2hiZY/5aVPxRC
 kGisZXSvQmV2HgWCXS6uJ934ZfrPUE2QkE0QVXkt8Hvcw3A8Zn1hklfH5MtrNxfz8ZwoAmsIb4E
 9T1pXQ5IsF46hR8ZTeZPSpn2I0H1cRtZKjCpMcVlrP/aZGCfMhfjNlVFKCowE1tRsmh6QhdpW04
 4EMgAS7UrVOb8q9lFkeDdF0Das9EaBy1LtIc+LFrg5FxxakthOjFe/Dl9Gsduhh/63gS9x63zfq
 flMF8ZmJY5LZEKuqqpxug6BTPbKgqw6kvfY2Ge/ofYLUkovkC9819c9s08xLPjQNXhF309DglJ3
 o5DtqZMDozd3Xo5oQ2nhfL+Qpq+wfTLp7D9Pn0mY7bZNaXFVhzP7f89vrvKYhWpNeA995rnSHEp
 7prd9ZF60hlmzft/gTw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 clxscore=1015 phishscore=0 bulkscore=0
 priorityscore=1501 adultscore=0 malwarescore=0 lowpriorityscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160021
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_212742_098988_90BD2F12 
X-CRM114-Status: GOOD (  11.98  )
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


