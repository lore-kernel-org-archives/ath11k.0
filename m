Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EECC2606A68F
	for <ath11k@archiver.kernel.org>; Wed, 23 Dec 2026 07:03:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vIS+KsOb;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LUYS6gJw;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DkfIaZst
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=r/xjY+RSOGr8oW2PwpuQ5SI8xfgQ9GViIgWBddIpsuE=; b=vIS+KsObbvsqDz
	BfB+icllLx9/ChjX+zE7eR1rgEXEhVjPlbLrPPABIPL1JLNrFIEUl/3v6Jxl/T/Wc4xDaJn7M80DJ
	cZTmPjQSfey4XvMq+yIsWNF0h/z5+QKYgJACc4MlnyRC6RFfhO62UCqJQtikhm6DUymUhVaAbP/4i
	XdhUh2zIGMJ8kyPyguhE0TWXNFp9yBm8ChUbVmqsFJSGW0v7eAhDb3S0ZSrlGBgDDbXHfY7cBCAGX
	F5h1YDkMGbv5fi4TOxbg/80W15VPSUGPAYlr9+c5adaKnsSPdCIC3X3Fd/fB9ObIF6LVGWIYNqaKx
	HJ6usF/UYMahSmRJBgZA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgGO9-0000000Cf66-2maX;
	Wed, 23 Dec 2026 07:03:53 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgGO6-0000000Cf3c-3QTa
	for ath11k@lists.infradead.org;
	Wed, 23 Dec 2026 07:03:52 +0000
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN41Yvr1646922
	for <ath11k@lists.infradead.org>; Wed, 23 Dec 2026 07:03:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=r/xjY+RSOGr
	8oW2PwpuQ5SI8xfgQ9GViIgWBddIpsuE=; b=LUYS6gJwNBYX2cWqcMA22T6kG1W
	qCRdzvn0QutLlh9MZGOJ5z2669DLIk6ZccwiKrPPMJTarUFph3i9GpGgjlcjXyu8
	g1EfVVTkgRhvRpDyFI/8Kk8INLdvKJF3tEYHVE2y5CRSmux5Tl7cSwAmgCBrcxRT
	Er6E6yVq8uqUilrUWRiBAVsn8nUYVDgCh808pJb3Wvt0l2vp2DdhGdbdR0CcX/hQ
	dbdMYT2HcS4F1DgMeLvcDhYKdosf4nLTUPe0vEhdULF0ihb6VicPH3Wd2pxvd4Q7
	yyp9HNiEaimp3AGXPXJLtCLRMCxwRUseLbPk3YZeV2vk2rX3kng5StDbTAQ==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqpww40jg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath11k@lists.infradead.org>; Wed, 23 Dec 2026 07:03:49 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f55dc6138cso15918005ad.0
        for <ath11k@lists.infradead.org>; Tue, 22 Dec 2026 23:03:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798009429; x=1798614229; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=r/xjY+RSOGr8oW2PwpuQ5SI8xfgQ9GViIgWBddIpsuE=;
        b=DkfIaZst1Bep23TMxLVLtm7/3t0e4T3dQWnC+wSrEfyF+UmJNUcrGLUQcdUlg9PHk6
         p4xtkQokVafIIKteN/IaUTukMemWZ3BXGY+rDT8xXtVNtrVk8N9k7lVJ2ZTulJwcHqQ4
         FY93kPNiKPYHzOTGA7fc4J1aYMQPOQ4UwGDUFIcC+tgkacrmXB2LIbxVrT4auzK6f6ib
         UnZ3eZ8yb878mhUEF47QCmOYQChjOaY6f5nvEGZF+ym7b/0CFxWQqMVs3KJYxXf3m6LK
         rXXno8UYFOWfgyC67lsRkHfU7Nyba2Hm+tWiWJtyHwaGIL5Zuo29kXYX1IgOQp0ZCddP
         aRkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798009429; x=1798614229;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=r/xjY+RSOGr8oW2PwpuQ5SI8xfgQ9GViIgWBddIpsuE=;
        b=XUJOHujY832mUJgfuDxm9NCOy0E95BbAQEpZX8eFAzHHN85XUQnU8ib6RGP4+v2Cks
         tP0+mds555wfYm178OsqZ4IiVclp8mohvsuy8caMFwmo/H5BnrwwqFcqPtdHozrPH2M5
         vLdSYK1Uh2VkG86Y3xn0B/+deoptI0alSrQ58rJIAMX/iEGXTKCN/H3XOp5AMJd61Udw
         elBepsgnW186962bZpt8sSoG1ef1QHi/fUgP1sd1P7+ELyiNEou9fCwbp1BEkriaZxNN
         pigvKjeTH2FsoycJJ8jLSrYbeJ56LSy8oqeIplsd3+Xbbj5qU2fkIhm16WArsdJuvsC6
         pTwg==
X-Forwarded-Encrypted: i=1; AL+hErHfiFZD3i8Nmnw6K8i8izzhJvBdw6hGqGeEgChI448q15ofBdfZEO/4+N5pIQt6SNdnJ8/8CZA=@lists.infradead.org
X-Gm-Message-State: AB4q+uFYN+MrH26oOMpXigwxYwRnePduXLykm/QbNVJKzWdjpSwCIQ7u
	AC6qZOQbe6IQCRQPDWneWDJtH38UKwCc2YBSYJi248shAFILONYGs2iS37/dKV47+imsM3GDLqQ
	bvdjfobOGxCnPs9Ce06mAh3bvgumolngH9laeC2wfuVuIXy0jVfhqe0Do/jSm/aWnl8FCVS+P
X-Gm-Gg: AZFdTZcTkw3GOe2ZR08ceJZ0Sc2V8Gxg+ctkjaM4sG+0pv1tOzbUONAQd5wcPS4dX4V
	GPYmUH9u8jZBXaw2/gYS2LDE8faDz/Z4XJYfKHbzr0+zXshd+ytzGIJyrFnpXjBzn7foWYVnjVe
	EXhkV5UHlgKoDwlul+hxtznzYQVeXsunhU/gFm9JS0U0GWp0L00BXsw891hjVS7/OESlv/422fk
	bMIo+/0uFG4hPDNCRYH83fcMSxUoA/jBIcwvaNLoOEwOW9lMuxXHCZpVGYayljSZVKDyuOG65vm
	t306CtXaZNAI23NtkfWaUl3IXIZ0lf45qXMLw1qg1/akT3Ca1v45cvYv7cak6Nx6g9Vtqziyo7s
	gddRBnsmVKd9NkqvI9QYqka4NWxEYGLUvEi1LGW7c+VzoqL/cGDPALwK+qZ0YIoekYwyaNrW5Ay
	TFYJbZ0t9puOnLEX0Ao+X1fq9MF0h78pFYWTvRBwHFY5rl/+E=
X-Received: by 2002:a17:903:1a0c:b0:2f1:7ba9:17f5 with SMTP id d9443c01a7336-2f7722820b7mr31842325ad.40.1798009428811;
        Tue, 22 Dec 2026 23:03:48 -0800 (PST)
X-Received: by 2002:a17:903:1a0c:b0:2f1:7ba9:17f5 with SMTP id d9443c01a7336-2f7722820b7mr31842105ad.40.1798009428212;
        Tue, 22 Dec 2026 23:03:48 -0800 (PST)
Received: from hangtian-z2-2004.ap.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a1a0120sm85815605ad.2.2026.12.22.23.03.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 23:03:47 -0800 (PST)
From: Hangtian Zhu <hangtian.zhu@oss.qualcomm.com>
To: johannes@sipsolutions.net, jjohnson@kernel.org
Cc: linux-wireless@vger.kernel.org, ath11k@lists.infradead.org,
        linux-kernel@vger.kernel.org
Subject: [PATCH v2 2/7] wifi: mac80211: gate DFS multi-channel combinations by opt-in
Date: Wed, 23 Dec 2026 15:03:34 +0800
Message-Id: <20261223070339.2177493-3-hangtian.zhu@oss.qualcomm.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261223070339.2177493-1-hangtian.zhu@oss.qualcomm.com>
References: <20261223070339.2177493-1-hangtian.zhu@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=PZxqFShd c=1 sm=1 tr=0 ts=6b2b7255 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=wOVc4LG05g-LnUb9HfUA:9 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-GUID: RGBzumKMqEkO-TwiEag_5Pyv1v2M8FgD
X-Proofpoint-ORIG-GUID: RGBzumKMqEkO-TwiEag_5Pyv1v2M8FgD
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAyNSBTYWx0ZWRfX9bcfJl9m+Fd/
 MRwD+sIiYRVZTS3TUC5Rdb8HNIb2POhXAlNd0Bh1YuNDehzjT598Qg8Uf3XsclMpX7PlsIfTliv
 oEiMU3HubhgmlUWFcyq3ycyw2Y9utrE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAyNSBTYWx0ZWRfX/KStEQtH3oAn
 UF9hoVp3AfMsF659UqBazbv+tNQWJ1XKm8Mxo2FnrVtJer2PEPuoJpF+m8P0Bdm5bbPPJvc+OQO
 6k8ZbhpCz3wvNZoSYM4tJAQcbMvgIjrZl0zLwPQvX1I0/GU49w6kp46QB/vM+e8ftpZQoEZeopL
 Hz8ReXUcNpx0sJ2t0m9PDd6BXVxvJHTA6hlpm7qz4RtAXQIjd6P7rT7HMNwtAqfFprliCWbsFXL
 ClOVt3EsRcPIw01mihpTfaAYTX2bLgXOHtYzBQBGRtjJCagM+mflgGwb9n4+y5mAk6p5G6HySps
 4f05SBlcgL6dcX1fWaGh5vYyEi/C/s8QNivKVYn3Yd5nmz2ZmgL5Bl1min7avAUdJvbwTUhMGgx
 3nqRBmUX2hTcd40kA+JBChgNPzYdZfzI0URXha8NYMB7AES7ignlKjpDdUDQVteimL3BuFUmN5d
 PhBaLVvoawwvviUx+9g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_02,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 priorityscore=1501 adultscore=0 clxscore=1015 malwarescore=0
 bulkscore=0 impostorscore=0 spamscore=0 lowpriorityscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230025
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_230350_988216_4A55FA92 
X-CRM114-Status: GOOD (  14.35  )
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

ieee80211_ifcomb_check() unconditionally rejects combinations with both
radar_detect_widths and num_different_channels > 1, even when the driver
sets radar_detect_chan_limit_override. This prevents mac80211 drivers
from using the explicit DFS multi-channel opt-in.

Treat radar_detect_chan_limit_override as an opt-in gate in
ieee80211_ifcomb_check() so that drivers providing channel-scoped DFS
handling can register DFS-capable multi-channel combinations. Keep
rejecting such combinations when the driver has not opted in.

Signed-off-by: Hangtian Zhu <hangtian.zhu@oss.qualcomm.com>
---
 net/mac80211/main.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/net/mac80211/main.c b/net/mac80211/main.c
index dd00f126f037..10e1b210b3a2 100644
--- a/net/mac80211/main.c
+++ b/net/mac80211/main.c
@@ -1113,9 +1113,13 @@ ieee80211_ifcomb_check(const struct ieee80211_iface_combination *c, int n_comb)
 	int i, j;
 
 	for (i = 0; i < n_comb; i++, c++) {
-		/* DFS is not supported with multi-channel combinations yet */
+		/*
+		 * Allow DFS-capable multi-channel combinations only with
+		 * explicit opt-in.
+		 */
 		if (c->radar_detect_widths &&
-		    c->num_different_channels > 1)
+		    c->num_different_channels > 1 &&
+		    !c->radar_detect_chan_limit_override)
 			return false;
 
 		/* mac80211 doesn't support more than one IBSS interface */
-- 
2.25.1


