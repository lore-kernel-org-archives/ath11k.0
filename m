Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86D1D606A32A
	for <ath11k@archiver.kernel.org>; Wed,  9 Dec 2026 19:33:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PFlNwP/4;
	dkim=pass (1024-bit key) header.d=mail2.sysu.edu.cn header.i=@mail2.sysu.edu.cn header.a=rsa-sha256 header.s=default header.b=cKZ7LWmn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=+qUuFKiIeTZTJ+ivd7NviHWoTRfTgkaFG/UqfK+Ccqc=; b=PFlNwP/4EQEb6SXWGKXHzRVXlx
	Om+roFE1fHI23JTR9cuoqNMGP9zRK1SCDsspAvtnKm6CpPN1/QCDx0vU02QrTEXmlbMToHNu4kn3G
	28GAU+ON9Gfk15sbcDmq8MhMR9bIKDhXmZ6VlyYJ08ohFqPOcT7elzPpJCBp6ieRmSdEz6wKIOfmo
	iPCAzeQs3FdO+sWH/qqC9NurISFfLIxRmUqiHmW+pzVlpXkr9Ap+Boj2ZVb4GTi4N+c92/jbHrl4U
	O0rVk48eTl7D0UBRczSemOMSUY7HaaJ4agO1G8hDFiXP0lSuVnMGJMfe9hG59mFyInzBE8FdB6y4g
	xl9Hdwsg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbNPX-0000000D9e6-3atD;
	Wed, 09 Dec 2026 19:33:07 +0000
Received: from mail-m49198.qiye.163.com ([45.254.49.198])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbNPU-0000000D9ac-3bAB
	for ath11k@lists.infradead.org;
	Wed, 09 Dec 2026 19:33:06 +0000
Received: from localhost.localdomain (unknown [121.15.210.154])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7057b6413;
	Thu, 10 Dec 2026 03:27:59 +0800 (GMT+08:00)
From: Juntao Hu <hujt25@mail2.sysu.edu.cn>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: ath11k@lists.infradead.org,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Juntao Hu <hujt25@mail2.sysu.edu.cn>
Subject: [PATCH 0/2] wifi: ath11k: validate firmware-supplied counts in WMI reg and QMI mem paths
Date: Thu, 10 Dec 2026 03:27:56 +0800
Message-ID: <20261209192758.65749-1-hujt25@mail2.sysu.edu.cn>
X-Mailer: git-send-email 2.54.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa25c46e45003a1kunmcdcb032a5aa4a
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaSEpNVh9PGU9DSU9MShgfHVYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKSUpVSk5VSUpLVUpOT1lXWRYaDxIVHRRZQVlPS0hVSktJQk
	NDTFVKS0tVS1kG
DKIM-Signature: a=rsa-sha256;
	b=cKZ7LWmn/LJCOANQ1T0zKgTm0j5VnztuCzuOOBR5SdHEn9qa+S3eNPmJda9nD1gGcZIVUzhjbR70M0DKeWbAS0b8UsqQnRLJ4DV19zcW1x5THpODDASF9oTTYDVGfjVS35JckupdR/ui5BOx0zXIONKYZa8kHqiqTesaVMPJ3RA=; s=default; c=relaxed/relaxed; d=mail2.sysu.edu.cn; v=1;
	bh=+qUuFKiIeTZTJ+ivd7NviHWoTRfTgkaFG/UqfK+Ccqc=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_113305_129705_2558A1CE 
X-CRM114-Status: UNSURE (   4.11  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This two-patch series fixes two out-of-bounds firmware input validation
bugs in ath11k observed under KASAN:

1. ath11k_pull_reg_chan_list_update_ev() trusts num_2ghz_reg_rules and
   num_5ghz_reg_rules from WMI_REG_CHAN_LIST_CC_EVENTID without checking
   MAX_REG_RULES or verifying that the rule array fits within the skb.
2. ath11k_qmi_msg_mem_request_cb() logs a warning on out-of-range
   msg->mem_seg_len (> 52 or 0) but fails to return, causing out-of-bounds
   reads of msg->mem_seg[] and out-of-bounds writes to ab->qmi.target_mem[].

Both patches are compile-tested with ARCH=arm64 W=1 and verified cleanly
with checkpatch.pl --strict.

Juntao Hu (2):
  wifi: ath11k: validate regulatory rule counts and buffer length in v1
    event
  wifi: ath11k: return on invalid mem_seg_len in
    ath11k_qmi_msg_mem_request_cb()

 drivers/net/wireless/ath/ath11k/qmi.c |  4 +++-
 drivers/net/wireless/ath/ath11k/wmi.c | 27 ++++++++++++++++++++++++---
 2 files changed, 27 insertions(+), 4 deletions(-)

-- 
2.34.1


