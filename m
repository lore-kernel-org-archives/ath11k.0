Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2171606A689
	for <ath11k@archiver.kernel.org>; Wed, 16 Dec 2026 05:27:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hIdjQ2U9;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PdDo/1Me;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gOVBgJlO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=r/xjY+RSOGr8oW2PwpuQ5SI8xfgQ9GViIgWBddIpsuE=; b=hIdjQ2U9AxdMhf
	ENr0t7fp+p2SkngPEJB8ISWk1peY9V13fJw2a4jw/WOtVLMq/aI1FWJDke72ofO8w5rB8hYzeekDG
	Ca+3/OmSTCbtQzrTmRE0y56DmO5WgBG4gbICI6Fv4wSQ9OTvAU5oBDkuOzKb+XLBd84Srn4ngNAo2
	v9WlV9+XbIBWNhygaMgYFRkEY6aly7J2uAGpD7ohyf/XCAH3+SCbMwmxcrgKmrCW05ymmNRsDthaM
	UzVQUTMfzyQXYRmwPvVqWQP/pOzM9C3AnSKhaq+qo9b1q8Soqc0TLSVh4ditjEqOpst+0hqjxE8rL
	sjrPpvzgdRfYxql/L4Hg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdhY4-0000000CTw7-2oFz;
	Wed, 16 Dec 2026 05:27:32 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdhY2-0000000CTtp-1C2j
	for ath11k@lists.infradead.org;
	Wed, 16 Dec 2026 05:27:31 +0000
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG2U0x51861654
	for <ath11k@lists.infradead.org>; Wed, 16 Dec 2026 05:27:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=r/xjY+RSOGr
	8oW2PwpuQ5SI8xfgQ9GViIgWBddIpsuE=; b=PdDo/1MeYbxNDq9Z//HQE06fd4r
	5qDb5snzqJsnBm2z1LcFf1mjYG77PiC4WPoGBqog3kEu+muSgj91QnPSZlHZJtnq
	gAD57jjcHXMIdE+Tw9pM4cMcw59NmLLOU0DShmFsMSWgZBgi0oeQt9jcUci6Smhc
	NO3VVjd80E3NIh8ZbMpctFSzMOFLLiWCZdI1TaLQYvuhiljKGVScEfdLrGBSECxv
	/WpNCYs7zJD/tAAz9/kwrbCw5WyZ59eWLDcsCandiBuKshitxnrprTtj3nYT3qsA
	aaoEDWEs1STfKBZ4oo3/aqp0N/+IVOvoxVOVTL5PqKEGbVcKgljEtPe0qbw==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbcft0x7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath11k@lists.infradead.org>; Wed, 16 Dec 2026 05:27:29 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b41333cb47so1620544a91.0
        for <ath11k@lists.infradead.org>; Tue, 15 Dec 2026 21:27:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797398848; x=1798003648; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=r/xjY+RSOGr8oW2PwpuQ5SI8xfgQ9GViIgWBddIpsuE=;
        b=gOVBgJlOKRNcQbll4+2H+U+Ff9qc+XGqxU0MchA5AmNYEPrnMK3nkL49KZ5+StUehS
         K6gksu6A+plsTGbPRFs0uedQ/Oj8Md4SSEvJyWZl7KZj3quVHH4QD/nUdp41B1CRuMIi
         k2Rm/1+2UZdniUTW0Ce4DMLCd9HDA7u6c2Yf3leFSN1ligDy7wcb9HVSG2OlwDf0RmNm
         VDrv+4nOBYnfEAZOXjyxf7CuKK/kZTVFn49G+zM3cmIsGE9xfs7IFLS5b+96Jw3hG34Z
         1+2CVDZ6X4QtFl2G3CZSgKWV6TQQkWeC2YIH803Y0/1R4UBNsmmOBEUDwFg386EE0CMc
         Tzfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797398848; x=1798003648;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=r/xjY+RSOGr8oW2PwpuQ5SI8xfgQ9GViIgWBddIpsuE=;
        b=X2rLW0r4MU3MXVYe/aV52ykWwwQIdMksJXCl+hyCyWlBWOeNZoJMcvinZMC5KA/+l/
         PY4GZi9POQqmXQndHTURQTyxXXi74IgxNbAv5qco0tBNBJSXBSxCwqQaoI+yNKH4x46o
         YyOsOCMJGL8eyWag2SVCA7bhK8j9uOl8gIQBKBGek6ALLptHMo0JeZvSeubfOMQYJ7Dj
         c66UVgA+beK/w2SF5EF7YDtgMKmmsJQZmRAZBGNXysdziXkl4sOXJBBSwHXLGwBQh15f
         T4z3EEStHRADv/u6l+u5dIQclGd+qnOePdmH+zeHgKjNvetORKs+zkydFkloCy+aPCa5
         omtw==
X-Forwarded-Encrypted: i=1; AL+hErHVCWbJEYVBfJ7LO6GgBxP6mxndid2jsOD3YHs3aTejrbx4LFxBS7iMfeK4HKzD0FHlOpMdxSQ=@lists.infradead.org
X-Gm-Message-State: AB4q+uFmv1N1UeJwvYSVzn1ZVTXYzUI40a2WEC61171Ab6VaPHgx4Ubu
	d/Y+9mOZZb88zHtcYNJOiwSXUCl6ijdoG5rxkmb/jBQkkrCNS0kMdt19Xk9LpJdjJ1NrCzerBDU
	yfUHaI5lOhW6Oq8otHxLyVnmwdl5w4GSMk00ldjDND73KB+/AZi0nuEt2PM8CdP8c7jtAqdGi
X-Gm-Gg: AZFdTZcEO/ZOJeM4BoEqDeSKtC9UfGy3amt0os5UbYBUwp9dHm4bDhUmid+IfjjtWgV
	J8RATMva/gkCuYJEeN5LdWEZEjnxNtbWL+Z+cm4KTbRFP8knbTBpWlIc+awc8KTYfWjUlIBfTWg
	M+L1XTJeV2IBJR42pP1r0bxWV+oYMS2Yc/n+FnusevHvZj3VlxZ40Xsv2ZK+3LSsb81HTWbWMhB
	/Mk8xPQu8YXImMVfwkeM2laQC86D4poneCG976BfhM3OBrope17zGTCukGq26NV5CVDhK0hUyT5
	Wu/w1D53OBZkDd+DwR7ubhoO5PDsmhgXA8W03nqd4qUZl0CUjd/WaA+i0Y7VrYGbl68csPn2us5
	svi2loSBGI1rYMruyEysKYIGzbAyKsPVmzLUuY4OM9rOyx40pgeyQ5m7excx8eWivAwmrbul0cE
	6O8cS3UzWasx9QQ39vY9LDN/omDX7w+HzLSue+IF1T0Rf5RMc=
X-Received: by 2002:a17:90b:2252:b0:3b3:cae0:2b68 with SMTP id 98e67ed59e1d1-3b94ca0b629mr852389a91.48.1797398848109;
        Tue, 15 Dec 2026 21:27:28 -0800 (PST)
X-Received: by 2002:a17:90b:2252:b0:3b3:cae0:2b68 with SMTP id 98e67ed59e1d1-3b94ca0b629mr852367a91.48.1797398847440;
        Tue, 15 Dec 2026 21:27:27 -0800 (PST)
Received: from hangtian-z2-2004.ap.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3dae658d6sm1212708a12.9.2026.12.15.21.27.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 21:27:27 -0800 (PST)
From: Hangtian Zhu <hangtian.zhu@oss.qualcomm.com>
To: johannes@sipsolutions.net, jjohnson@kernel.org
Cc: linux-wireless@vger.kernel.org, ath11k@lists.infradead.org,
        linux-kernel@vger.kernel.org
Subject: [PATCH 2/7] wifi: mac80211: gate DFS multi-channel combinations by opt-in
Date: Wed, 16 Dec 2026 13:27:13 +0800
Message-Id: <20261216052718.796129-3-hangtian.zhu@oss.qualcomm.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261216052718.796129-1-hangtian.zhu@oss.qualcomm.com>
References: <20261216052718.796129-1-hangtian.zhu@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=C9Z8WgP+ c=1 sm=1 tr=0 ts=6b222141 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=wOVc4LG05g-LnUb9HfUA:9 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-GUID: tfUYxcNsiTtHSHAzF9HfWY_kDnGxBaCo
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAyMSBTYWx0ZWRfX9gaxnNap5u7J
 nlSH9ydMde/qwork8urZ5tD6wmaiXyred7boeHry0dIZDjdrlmzQDIFvPDQLiHUG17n6VdEI4D0
 4cWW6WYWeIu4tdYNNg82ShTY6CIxlCvvqPb7zgiYkwaHbHiNlve3Sz8jtjqDa1BEpvevf/vZu73
 VTCz6IBBPFyGTpgF2FaWApa29Nk3XhHVx920LnB6FvbVTZdfGuiiGAi71kkxvfewDzcPSoggBMB
 y3RLdIZL91YUqG3NzKAUwwm+3Ra0CE/3Xp8lAXwmdiIWrDkOlfH+U3UjyFKhncHHGsHDle+VJPn
 2RqfmD8aZIM1kjA2JeFKEb6iyIzDE1qfORm680hsp7IuQl4/y171RINQ4Fh07U4PLY+dia4N3X+
 Ws4ydJ3HgvT+XwawAvdiNtqhH8yE01r0wtqbcVGWR+l+6wdzzKHk5Lf/giNQ1HbWYo2Hx0THtVf
 mI6YeC3mbfWagrUCZ5w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAyMSBTYWx0ZWRfXy4uMbLHUL8Gr
 Obvgn3sC1aYIzHQRWL/BOmJrX4aSX53UfdBJfi/DjKC/gdWuzbHDv5Cumy0OheuXPMtUF/fUjhi
 bx1qUN5eT5Goqq5hzhn8ZJoEZywIt5c=
X-Proofpoint-ORIG-GUID: tfUYxcNsiTtHSHAzF9HfWY_kDnGxBaCo
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 malwarescore=0 spamscore=0 adultscore=0
 impostorscore=0 lowpriorityscore=0 clxscore=1015 suspectscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160021
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_212730_437050_EBFDD6CF 
X-CRM114-Status: GOOD (  13.88  )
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


