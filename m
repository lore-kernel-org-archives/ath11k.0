Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C988E606A690
	for <ath11k@archiver.kernel.org>; Wed, 23 Dec 2026 07:03:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bj4CXQjA;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CFeALfdG;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=c04RjZaN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=e0TP6lXDZ4prYaM6v3ymd00dJbOWwwHJfD/BZBWrKqQ=; b=bj4CXQjA/0XBu7
	/mH/n7KpjEnWt+1fHARxfkj2RD8U1/l1nXzTxqMJYwFH+9pFwtLf/4Pae1X7ocmfiTsjm/5Bp2mlQ
	IPbQ4p2E6nmQ12BUOYeogADVIt/TRPgduEv4cDW3EgpkipZ0PeLrNuxEZ5PEiBLU1MUcSZfNcP3OD
	x70yKT0rWZrQkEDMC7hyyodF2S1qs8d5acZBM8OJtXhq547XDA5j+6LRLwGZUL+85T1H9CirbxqEY
	UbqE8WhZmXJbuWT/dlNZgz4kkhDIvkluQabX/LZYBdx6fD5nXGE7+IjmzDRVFQNpKxcfxSOFut3c4
	XEsSUXVaTRiciZgrVp+g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgGO6-0000000Cf3i-230a;
	Wed, 23 Dec 2026 07:03:50 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgGO4-0000000Cf2i-2qOU
	for ath11k@lists.infradead.org;
	Wed, 23 Dec 2026 07:03:49 +0000
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN41O8G1646408
	for <ath11k@lists.infradead.org>; Wed, 23 Dec 2026 07:03:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=e0TP6lXDZ4p
	rYaM6v3ymd00dJbOWwwHJfD/BZBWrKqQ=; b=CFeALfdGgXTQnkcoTAzIFs2S021
	zTwErLAyjQ3b9ODDjF2jtV+EQSOQ85wmRtuclNrlWpgH0Fycz0lDq4ziaHlZ11dN
	sedxAdtOxUSH8pRdXNO1QBBMzHLor+P2B/+4xD5XoRZSDbNFuc2n6Lm43oH8HhAi
	Y0EXz+EDBuYbWGInB8s70CKDuTU0Dffca7qaY0Ws2UA75NIpsvfCGTz/nUGGLQ8Q
	pjDJZuhO7k/andHt0zRkf3gkZaZI5Kqokh8l/jfwa/6n8T3Bh+ZVuY6nlhZIz4h1
	5dzXEYmeLW37ga7fm/fe411pLUoOVNL++q1RXwlP4MZ71V+PK1CZpoHP42g==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqpww40ja-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath11k@lists.infradead.org>; Wed, 23 Dec 2026 07:03:47 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f7316bfdd6so16986725ad.3
        for <ath11k@lists.infradead.org>; Tue, 22 Dec 2026 23:03:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798009427; x=1798614227; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=e0TP6lXDZ4prYaM6v3ymd00dJbOWwwHJfD/BZBWrKqQ=;
        b=c04RjZaNeNPLeXFZZEwtJtQzsP+8d+g7CxXVH98t7eeAhM0Gw6T8YKWqlr3Ia+5K1u
         WpgyH8s8jYV8IYuWJuePHqtstVKSs5fcWLfZAD24E1jFxmD5C4CrLB7/ytfH8zh5M8/X
         ferYYHE0fmfvqUYBBBOBu6KWsIayopvT5PssN739r+eViVMSd8OqlCpA4Hw2Zb6iJKUi
         g6AHSrTtaC82zWzwik9WdLxfT3Wd2Lp3hG5FLhfm5PyBSIE46ZatQjgSvj809Ts8dojA
         1SLlJGd7h53eUzUnXvBeZhb7U4OMwiIqYyhdPJpId/mrQbkIeX2bTQgz9zcNZhw0HcFS
         0RTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798009427; x=1798614227;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=e0TP6lXDZ4prYaM6v3ymd00dJbOWwwHJfD/BZBWrKqQ=;
        b=d+K+z7cmNKYN9qeBQ9FX0ben6QSGAYv+E3Q0mXd17Z9YAou9XC++Wdpzx5oAcShpN7
         HaBUvemrXoBqPVAHbhBQAwUvoqkzVw8t139qOFI9jcb90/jVqMCnHYBTvSr4SnnJslJl
         fzevUFuIrR1mTmqzwqVCjIOtb1Zktf+XovjxtY3lxOGatXByLMXB9ggoHljqiCX9c0Ov
         neOGKH792SQqRwJz/074aDrgc1JfUSFEM9Iff2UzSaWxPQwChHf5v/LQQ1SMlGlkXnxE
         G4y9bS2TXxPqutQO6nhSYBpVMOxUGZaECxDOVa2nH/GU94Yj4QMmRUkFisdtKT0zhByr
         J1xw==
X-Forwarded-Encrypted: i=1; AL+hErEElDgoXCtNAeuIEtJeDOHGAdJI0iyiWHvUFjQLpZIP9OnxPfd9Y2GvuxWr6RrD1IVIWYkbLeM=@lists.infradead.org
X-Gm-Message-State: AB4q+uE3OhlbFYt6gxUtqNcUXS1uF2kjK0JW/ZnniFIwkHI0QTpjcAyR
	A7B+gEVOKOwNUfp7E15Ry0NnK4oYygxSAg396fQ2ncNjinjpNIftVHcigwgAUrG+OB5sZFksPV7
	Ci6FPmwJ5A/w73/jIQkuRtCHSeu4I6ZCRGpTjzBPdTy76iz2d8/pHzxydkMpkYKw1yiaLlpR7
X-Gm-Gg: AZFdTZdGMeTIS/ZVax20e5R4nBhXNNzlT19s1bf38A43YCs7AsBlAHDD0K2Bx7RddYq
	e0nQD9W3IfHl+rFKsZk8E2i4RjgodPYwvj2Q+0YkP7lqPYK0Go2Q2Chgv0SdIQ2fyPNMxqOUdEi
	Yd3M7w317UWAEOhHfUbcj8PsJ2W8XNDTiS2CEeFkg6EgiQ546Q6YktJANB7Ikf5uze+QYRZwrV8
	0qeDRe0KvtwsdXW4YuLfGFatDvX4EkbszoQBAP2LtdrMkr9dC13q1PWRLPszaO42aEa3UTENq/r
	TdEpWXLDTWPvfrgnxA4GyDsIce5Ym9uClq5MRdQdBV8IQtSYjr0mBc2/3O+t3Gn6xzUnM46rGsd
	gLZfj3hRnT/f7T1zZ93CiiUE+yqvrHmPf+NTCZW/SlruPBMlDR5+9+aNGkuF3g654MjYH98QRIk
	F+gd3TNLt2Si0htBfwFNKL4vZ2kb0hU5Qmk9is/UqNWzSux+I=
X-Received: by 2002:a17:903:1663:b0:2f3:fec6:6f04 with SMTP id d9443c01a7336-2f7722fea6fmr42982505ad.27.1798009426503;
        Tue, 22 Dec 2026 23:03:46 -0800 (PST)
X-Received: by 2002:a17:903:1663:b0:2f3:fec6:6f04 with SMTP id d9443c01a7336-2f7722fea6fmr42982285ad.27.1798009425954;
        Tue, 22 Dec 2026 23:03:45 -0800 (PST)
Received: from hangtian-z2-2004.ap.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a1a0120sm85815605ad.2.2026.12.22.23.03.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 23:03:45 -0800 (PST)
From: Hangtian Zhu <hangtian.zhu@oss.qualcomm.com>
To: johannes@sipsolutions.net, jjohnson@kernel.org
Cc: linux-wireless@vger.kernel.org, ath11k@lists.infradead.org,
        linux-kernel@vger.kernel.org
Subject: [PATCH v2 1/7] wifi: cfg80211: gate DFS multi-channel combinations by opt-in
Date: Wed, 23 Dec 2026 15:03:33 +0800
Message-Id: <20261223070339.2177493-2-hangtian.zhu@oss.qualcomm.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261223070339.2177493-1-hangtian.zhu@oss.qualcomm.com>
References: <20261223070339.2177493-1-hangtian.zhu@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=PZxqFShd c=1 sm=1 tr=0 ts=6b2b7253 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=8o6kGE-dFhJBEltvZYcA:9 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-GUID: gduA91S_tjZVCsG4JCH2FUoQIb6GCa42
X-Proofpoint-ORIG-GUID: gduA91S_tjZVCsG4JCH2FUoQIb6GCa42
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAyNSBTYWx0ZWRfX3pJSdGwCHcvF
 Wgn3fGQvw6TjJfLohx8h4lUgVdNftpO/HnsJXo94LlVOKZ0KjeoJUUG5BoBa78Lt65tliuS//13
 b/6/thhGpKk5DH39YOyoTIsRU7hxHoQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAyNSBTYWx0ZWRfX+LFCWpeMB16+
 9YNWok/zq5s93BVk1vlRbP9CZuQ2Y5mplGNChO3kFqLuBrs83bZyXK89JduICSbasiJvdsP1w4u
 mkUNa7OsulcvDjkOZupnNI9m7EgJLYQtf9PelteCh5OtwGuAFZDf2D5QSYYZ7FaEGQu/J1MdpKJ
 QYzW3TOurzd5MLpaPdjq/5VmuCVCrko/UiWie7QqdsE5TFJ3W43ZkHKsGsvTQYEnifftV8zk127
 Ema5LXwGIv1nJ7Wd4xdIbskbA9YfNVYJYTtg4VOTFahv9rymbWKQmft7FUqNqBI0U0GPJ1ags5m
 1c8iuEiKgRxs/sXtkoeHHJrYcVMADjgwaY4TwMHV3VDfRtFGOpqKD6roh9Ia5gETNaTXXomt3yv
 ifqavgSyPh46I5ma58DOo+/QRdMFiwC4FknAoKMVNe6CfNeG0Lk6tK4X9Voi/Isa2HCiNszd0/O
 iGcR3VoRUHe44KAnMsA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_02,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 priorityscore=1501 adultscore=0 clxscore=1015 malwarescore=0
 bulkscore=0 impostorscore=0 spamscore=0 lowpriorityscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230025
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_230348_834229_B833A715 
X-CRM114-Status: GOOD (  15.53  )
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

wiphy_verify_iface_combinations() unconditionally rejects combinations
that advertise radar_detect_widths with num_different_channels > 1,
even when a driver intentionally supports multi-channel operation
involving DFS (for example, DFS + non-DFS AP). This blocks
registration of such combinations.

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


