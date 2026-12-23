Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D4F2606A69C
	for <ath11k@archiver.kernel.org>; Wed, 23 Dec 2026 12:22:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uhsYMPwt;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=YEgIGMbH;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=XHdZE3R+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=YeDZRINyCIC4DL8u4RqhQK9E8e4I9h34FZQBg39+zYI=; b=uhsYMPwt3C60QK
	gQfAavK2Dsl2JQNfhUJuJ0MGKdAzAm1GZZpOneX++zfTZ1VPPzVY0NUHR6naSuYlU5T/tHl0RXyjc
	OeROQaAyy6zc/F5lf5yiqVSwMHRknSSTIXsHr5qMuDzY5mVjWoGcNYHDZ491PplIUYRCMWDJJEqJv
	KCviY46r9pR2OQ5Yr/q7SADWr8NHkooeQI5hb6ghADg7TFR7KXGjEHp+j5owwpCCdFWNpRgOUECDF
	uGgMDtYtusxsUpCQxBnSc9Uk7VPzjIDnG9yzvRYCGCHzPx1mBoZMeOKRNZUWFeMVXaZe/EEHRRS2Q
	HdmcM+LU5HhysYrrCSOw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLME-0000000DAlc-3tLq;
	Wed, 23 Dec 2026 12:22:14 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLMB-0000000DAZJ-0nPP
	for ath11k@bombadil.infradead.org;
	Wed, 23 Dec 2026 12:22:11 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=YeDZRINyCIC4DL8u4RqhQK9E8e4I9h34FZQBg39+zYI=; b=YEgIGMbHkrYNdIZvDmO+WC7NPE
	LUu8YiaaBNmN0sG+1WTxxZe0mTeCQZWC4Vgpv/1prcIMoEhgFQ31iNC4oowlJCgK2zDaW9/39j1oi
	LB2hULz5Eo6YBHEjbtJiiBAU2V9GY/kOGNdaIZQj3HvRCZoy+EJeU8z56maPl1WQChI4YROwCg+8K
	QCkfws5AFmEQZwbs4yptgFGBYutZ5B6ghRubdBYMz9iDvCK5q7tlVJ9J6/ylkyNevcY9Af2cDhpkN
	4/grdY1D5ZpjwlbACPwjEuxbq6hmFtpAsJvLCypmw2JQd5CJdxCvYBxIfonE/37rf3pEWeY5o+Hj5
	VZYzGing==;
Received: from mail-ed1-x534.google.com ([2a00:1450:4864:20::534])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLM5-0000000CBK0-22Z1
	for ath11k@lists.infradead.org;
	Wed, 23 Dec 2026 12:22:09 +0000
Received: by mail-ed1-x534.google.com with SMTP id 4fb4d7f45d1cf-6bb06dc1fffso2076950a12.3
        for <ath11k@lists.infradead.org>; Wed, 23 Dec 2026 04:22:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798028524; x=1798633324; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YeDZRINyCIC4DL8u4RqhQK9E8e4I9h34FZQBg39+zYI=;
        b=XHdZE3R+bxBtTDdIc7u/cl/HzyDAIca9diIZv9WxbjvqeS+MfawsTtt+6TvH0rvCY+
         4y0BIlz2ixzSmKyX6DPV1udItauyQNrsFr4jg9FlhqkkFGse1YaV+JL3LGp3PaleS/O4
         Y4oL41fkg+SkTyxGVY20Qs4kCxBU/w0jnDreXBWfYk2G6DFmsy5Un7BvH9bl6pdvAWWD
         tqc8jca3EPkU8tWsQj5blfK/RrrNk8A6bJlG8hZu9id0TOazM2weg4EXRAbzSE4b4A7D
         lDjcKFtX8n51hRVtUWhnO5p//Z+ON0ZsMJNZxFL4AltIAsq5hNOmgz5fP/bitUxMMwMr
         RvGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028524; x=1798633324;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YeDZRINyCIC4DL8u4RqhQK9E8e4I9h34FZQBg39+zYI=;
        b=ylbYBgLp8s4FOCSVdR/nuEpcEBw4HfPrcBRFpwyZXz8QGGQEiGsiNbMJvzmubzJ087
         kLfglsI0M8CZ1bVsS6nyqVJLfLw22ahTfdwxsANlOAkWSYU0679QRIhKAAgNtmyRsyxW
         ZONcsrWvtg2sTwMxNqTOxrmLoVbf2cWmwcqwx/Aw8NAgdwGaZRXmJIkleoP3pgmc7Klq
         fp4twWNWn+G4Fl7Y+dSfY2vBQ1219m7HCibTZ8A02QlJEEIIRD69rwuoYpiWViHqMsxk
         hQ020RANF4VIADHxgMKWcaiToRtA75eyW87yrtjr5kB+NbKDoS2vvW/QpotkPFJT+9yr
         E0qw==
X-Forwarded-Encrypted: i=1; AL+hErHLgBdAP7N2BQfhazQBa5WNGq/L6hzKxOR5ewyh2yEtzRDDuYhTxXYTGG2GdB9Xoe9Ztdaxrew=@lists.infradead.org
X-Gm-Message-State: AB4q+uHMZ4mtI3s/M/k0D4s4ywOJE2SPVe58TFX0OMvZVgUk9DosyZy3
	oFGQRoKQ381e9RIOasFazuEOR8pu0XJ9wjcJTM6fTNI/iz9zvK31IFKnkfqGlf2xPg==
X-Gm-Gg: AZFdTZcBdAOK8SBB5kMoy0t5OWW+TcJpcELlYM8GUaznwNwR2ynegYvyEOw6uJMbmTG
	JU4zuyh7INM8GxQOak6heK3kBM018OI8lFXpMUR0Fjlz+k/v8qmqRP+rm9O9AqYD7VriVISZDkH
	KFdmpTEEbsx9NfI6iBWECuavA9YVDJ1n3bAG1sUUaO9FTk6ECatl1MwmoorWaNhkEbdm6KUZthg
	W2mU1Ns7ILQjXgiBY0VkoZ9p7Vrl47vVMTYdDJ3LdUPj/7ca3255Ale/4NDpFyxPAikBlT9EDTE
	+vA5O8Yhbgl5bS+/9tQ0h1Tk3TyxDkddr+LwLPcWdAz+QfkDfmjLkgQYMiZFEFj7W6w2D2kXqYn
	pJw7ArNfmWDBq6sUWKI/OEuAl+/r9aQhetSHFiofDlB6reKE7gLWQsbb6+BrPN2SWCPG7AO246p
	1R9LwIObBmHsqbEf8lrVSJDQDxfsR+Im69noI3dzdUkf4PQD2LW6YBPogCjq0RDmo24pnEegp/w
	7qZV55xZU5XcDMZky0q6PEGxzKFmNR/MPPy4D1n5w59tv4tYDOT+oG5NBfILPMZWxMG3HMjl17j
	tyuXSZn7GcLqE5xOo4f+aT1OvlBPl8qrXYDllooZpVPqWxY7zLjgE7Ywdarg6Pj28j/7ROwDNHG
	EvlZ117DD4bHnQTrTKyok2mGW9LrFLUjwiV8d0UVX1JxwvtHKXkrMtMEvVG8pZJRp1Hoah/H9A4
	TQA7QHZ+ASyARxyP5q1P/x81sJou9cafFH+O0nLGaGYQCSCJU1zEIHvOiVakGmsY8Ljq0cga+CJ
	PeZfo+C1FNePLdYYAoouiqETm5w7hixY5cSyrhRjUGQgr270yZ0/YbLpmlhdxDMIQJLSNu143aU
	EOipAwjoaoMXrKQtB5ps1nD0HLcbO2PeWA==
X-Received: by 2002:a17:907:2d86:b0:c56:81ad:3103 with SMTP id a640c23a62f3a-c59ea82a1aemr370378666b.34.1798028523665;
        Wed, 23 Dec 2026 04:22:03 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a65de1bsm323884666b.81.2026.12.23.04.22.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:22:03 -0800 (PST)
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
Subject: [PATCH ath-next 07/12] wifi: ath11k: print the sent management frames in the peer stats
Date: Wed, 23 Dec 2026 13:21:47 +0100
Message-ID: <cef102494738e0748cc8fc06f1ee72870cc7ee62.1798009677.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798009677.git.julius@bairaktaris.de>
References: <cover.1798009677.git.julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_122206_463065_A2142E59 
X-CRM114-Status: GOOD (  11.05  )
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

The peer_tx_mgmt_subtype list of the peer control path statistics is
filled from peer_rx_mgmt_subtype, so both lists show the received
frames. Print the counters of the sent ones there.

Fixes: ac83b6034cfa ("ath11k: add HTT stats support for new stats")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/debugfs_htt_stats.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath11k/debugfs_htt_stats.c b/drivers/net/wireless/ath/ath11k/debugfs_htt_stats.c
index 1c1a98763537a..6c2e392dae66e 100644
--- a/drivers/net/wireless/ath/ath11k/debugfs_htt_stats.c
+++ b/drivers/net/wireless/ath/ath11k/debugfs_htt_stats.c
@@ -4148,7 +4148,7 @@ void htt_print_peer_ctrl_path_txrx_stats_tlv(const void *tag_buf,
 	for (i = 0; i < ATH11K_STATS_MGMT_FRM_TYPE_MAX - 1; i++)
 		len += scnprintf(buf + len, buf_len - len, "%s:%u\n",
 				 mgmt_frm_type[i],
-				 htt_stat_buf->peer_rx_mgmt_subtype[i]);
+				 htt_stat_buf->peer_tx_mgmt_subtype[i]);
 
 	len += scnprintf(buf + len, buf_len - len, "peer_rx_mgmt_subtype:\n");
 	for (i = 0; i < ATH11K_STATS_MGMT_FRM_TYPE_MAX - 1; i++)
-- 
2.53.0


