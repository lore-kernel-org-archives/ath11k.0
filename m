Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44D76606A31F
	for <ath11k@archiver.kernel.org>; Wed, 23 Dec 2026 12:30:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hrEfbetk;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=peC+5A0/;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=Mcb1B7Ac
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ROlt/dLZTycQs6lQmnqU5s1nomkwFp6MPyNv19O2Y4k=; b=hrEfbetkcVdscS
	yzp+rmgWA4hV6ms38tmqqJ3c1gdM1/crjqTuXai4pYTd4Mx3F4JFFBU2CsvD/fqh7PeYaUAnzxe9D
	egy+oDUvfSwfZOVWgpEjllLTMXIqmessxWnPLm/Y5cyrIiLmQxwvCqpex0OYTdnS0rbuAxA+ErxSQ
	rZY+xgCQLqeM98ds64QhU8fGov2NRN39old5FrmSKCm4IJpb/7ff+ZwYlvlGgZIelF+ANTSIxsucM
	gJ25VbJlvtd6ZuBbMk13eXWZD5RBfP+mlCUecNJBdZV/pUt9gWG/ujGeQsLA2Vnz4vcV3NC4Kmw2b
	7c6NRELKk6T+imIWdgbA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLU3-0000000DH88-40UO;
	Wed, 23 Dec 2026 12:30:19 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLU2-0000000DH6L-0dKa
	for ath11k@bombadil.infradead.org;
	Wed, 23 Dec 2026 12:30:18 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=ROlt/dLZTycQs6lQmnqU5s1nomkwFp6MPyNv19O2Y4k=; b=peC+5A0/vjnVoPt17dj06/oKqK
	j5Psdo5uSop4NrNjg0o1MuQaaUgT019k8GPRg+mDWrLzvqubPZw+U6EJO6ey12FEOs1OrU57u3k44
	deDzwIPkGmq+4dnGsiIvFpSXK3oylHJykpv2TcnxIy0/kykwbgegD7G6efLQlYnnuXk2c2uysh+zI
	KcKMzHejNgo7JaV7GWH5iUxLBV8I1fSZqsnLML7f2k7fN7hlUGxzuiIkYGaeDXGz1tvq+Mu5Zka7K
	hCu4PpHHTGrXOFObVhFhy3I35hEHhkig7TIU9IW03VUK0kT0aB35AAdT9OPOI0sncPHtVXNdTMPSk
	JXzS8a+g==;
Received: from mail-ej1-x630.google.com ([2a00:1450:4864:20::630])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLTv-0000000CD4M-2pzf
	for ath11k@lists.infradead.org;
	Wed, 23 Dec 2026 12:30:16 +0000
Received: by mail-ej1-x630.google.com with SMTP id a640c23a62f3a-c55ca0025c1so295408166b.0
        for <ath11k@lists.infradead.org>; Wed, 23 Dec 2026 04:30:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798029010; x=1798633810; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ROlt/dLZTycQs6lQmnqU5s1nomkwFp6MPyNv19O2Y4k=;
        b=Mcb1B7AcuQGdTlMFZtiGps9/GVsyTznTSurn3zT1lRgPuuRFR3fX3rgCPJuX3D5n+n
         hIQ2RdH3jJdj36ok5b6cGY9yVjiQzwszLW1zjFFo29QBbTwCjNxCht+euh0d0quckJ0Z
         fksg9E6cuKjgosnRdSgLW6Foav3taHZnBZjMikVcbNyW9vK04XJfa+JuYf0o4f2xVL9u
         awSUsGReBeLhuSWK5K7GZV2qF0c8Jcf2LVWVW9/qnNebZj4Psccx5Dg/BjXuBLjIai26
         En5ZXHfogHhCBtbNY/gVjWbufLFJhSUgYuRKE3t8vuv9n9gmQGBO/lIYCxYOTf5/DTKp
         U/ew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798029010; x=1798633810;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ROlt/dLZTycQs6lQmnqU5s1nomkwFp6MPyNv19O2Y4k=;
        b=XBlg+yVOjJlM7MSV8kmVHHS1qogt82ogGk3c3rqkBitvLyN88Mq4a1mihdjlZXcrkX
         hNOMn6KvJSoCg473kH7giqH7fBj+BgSk1HM79oaeKD8dI1lfRQ88Lc04r8TjxL9wb9lE
         EyvAFSIBxYW8c6Y6pbG1XlX8Pc1HTUQzNJDRzSFOrbNRc771AVmNgz122NnVnoYJ8xxO
         U+aKpRPIsfqgXkeT9xKkgByMRsZhzmH5qoDdncq4vBl8nJd6EfdDnqrMdg0t8xwP5MvV
         knGLRzTp8iy5BqrK0ZLNunSWVjLb5oS8tK2oSvhxFrOTL8/LLIqebAcFauZX5blyHodt
         nCqw==
X-Forwarded-Encrypted: i=1; AL+hErG/QQxaSB6HMQ+MQMEHzCBjKCO9VupRRUWvfBd3H61U84zsdgmJJaPp4gtRe6oFRnJqltUxiNs=@lists.infradead.org
X-Gm-Message-State: AB4q+uE39pMXd1biIbLtcTff8gr7zP7A+YsOC1KULnvZOwTxNAvOtbW5
	hwiN7QMB4HguMAF1wOUqLwrdytD56QoDSqGVAdrjEck+hzOlE5eO0EJjcCwPGalYUKbeSuwgk1P
	W8Jto3Hsm
X-Gm-Gg: AZFdTZcpURwwP7qiOQZHR9L3xMOEQoovapDxTWFK5XuYaywj3Z1fItR1S7twItgRRaA
	tJvFkOJXfLqSafEfUST9cRqUMLYzrRPT1N6p655ItmnxSA/2rIC7sZjgBkIs44ltFtyeREC6a3b
	evIjWZHBEr75/uch4koBgvOiysJENjXSiEc9dWNVccHC7mTAzwPnT8aZkPiaAYnLnnqXidRFn2B
	xVtqVL/YJeLstBRDgDZHWDezY3DdLdjiMWaRqGURFfK9HJcdLVXwvAtW6OMsSpkTiQYvle32lZ2
	59b4IeD1gL2JTZkrDPtbwUgJOJrU4rNvLHswYz55RcYpLeAibOYWtkEp4lE0sU6AJ2GoZZBNNV8
	C69vQEr90yOATFlDWbBkyee6ROUhAjn6b2BEVPjWg2nrJoZRDBvDFt9bmehp+2t3GFuzEp0T9Vz
	T9wPhoOc7VRinK9TNTIkOAgSZbCokf8WYCSdzsEoo2Hyk+TGwQ9suKP2XKfFEjQX1QmEwNbDuuJ
	3cHmycAKKq9X/gvDUj70VpdlRvEJc4coX1/J2sMCebEPpyPSi351ojoo4JEdR9CyR6hqoxcGljM
	OXWEvFQ7+XD7eymjO9pmYH4donG3hl1N5vKroFmCsgtsBfb0MJjHl/uk2UszBbjn+2DDzGOgQGu
	xH+jH7YmMQIg5OwUsMdFrDbR/XGTkJCVBGGqfKmRuNVMqDLFjGpVxTyuHTU4SDShaSXAAYpmczr
	ADn5v6HQFkPkHliHN7uMGv4FDhsFHczESnsPCMO/Vt7c1h8nAAe8SHPiFwdZAQFTsywe6WznKLy
	LokxFUGs0VShPOXBbuzRwON44zuBha2n1bVAM+LBLoT+ADi/CHBtZodAhY9Ow42lYB4e37bGc4+
	NvY3Tm5Xoe5qWmJ3NM/BV1ZgiymPriH5tNT2xOCpZrv4sEXXJ3rJZC0=
X-Received: by 2002:a17:907:2d23:b0:c52:5452:10c9 with SMTP id a640c23a62f3a-c59ea81ac68mr383701466b.31.1798028529330;
        Wed, 23 Dec 2026 04:22:09 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a65de1bsm323884666b.81.2026.12.23.04.22.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:22:08 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Muna Sinada <quic_msinada@quicinc.com>,
	Sven Eckelmann <sven@narfation.org>,
	Sathishkumar Muruganandam <quic_murugana@quicinc.com>,
	Shashidhar Lakkavalli <slakkavalli@datto.com>,
	Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
	Ramya Gnanasekar <quic_rgnanase@quicinc.com>,
	Kalle Valo <kvalo@kernel.org>,
	Dinesh Karthikeyan <quic_dinek@quicinc.com>,
	Manikanta Pubbisetty <quic_mpubbise@quicinc.com>,
	Pradeep Kumar Chitrapu <quic_pradeepc@quicinc.com>,
	Jouni Malinen <quic_jouni@quicinc.com>,
	Venkateswara Naralasetty <quic_vnaralas@quicinc.com>,
	Roopni Devanathan <quic_rdevanat@quicinc.com>,
	Sidhanta Sahu <quic_sidhanta@quicinc.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Sriram R <sriram.ramachandran@oss.qualcomm.com>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Goran Sustek <gsustek@gmail.com>,
	John Crispin <john@phrozen.org>
Subject: [PATCH ath-next 12/12] wifi: ath12k: print vdev and parameter in the right order
Date: Wed, 23 Dec 2026 13:21:52 +0100
Message-ID: <ea8002447a928bb1f7a5ab9b796b5c0497354976.1798009677.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798009677.git.julius@bairaktaris.de>
References: <cover.1798009677.git.julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_123011_952462_3FEA7348 
X-CRM114-Status: UNSURE (   9.84  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -0.2 (/)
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

The debug message of ath12k_set_vdev_param_to_all_vifs() prints the
parameter number as vdev and the vdev as parameter.

Fixes: d889913205cf ("wifi: ath12k: driver for Qualcomm Wi-Fi 7 devices")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath12k/mac.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath12k/mac.c b/drivers/net/wireless/ath/ath12k/mac.c
index 429925b6270d8..8dd4d05bb6ee8 100644
--- a/drivers/net/wireless/ath/ath12k/mac.c
+++ b/drivers/net/wireless/ath/ath12k/mac.c
@@ -12790,7 +12790,7 @@ ath12k_set_vdev_param_to_all_vifs(struct ath12k *ar, int param, u32 value)
 
 	list_for_each_entry(arvif, &ar->arvifs, list) {
 		ath12k_dbg(ar->ab, ATH12K_DBG_MAC, "setting mac vdev %d param %d value %d\n",
-			   param, arvif->vdev_id, value);
+			   arvif->vdev_id, param, value);
 
 		ret = ath12k_wmi_vdev_set_param_cmd(ar, arvif->vdev_id,
 						    param, value);
-- 
2.53.0


