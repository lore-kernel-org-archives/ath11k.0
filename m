Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B89660A2639
	for <ath11k@archiver.kernel.org>; Tue,  8 Dec 2026 15:55:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CVi6th47;
	dkim=pass (1024-bit key) header.d=mail2.sysu.edu.cn header.i=@mail2.sysu.edu.cn header.a=rsa-sha256 header.s=default header.b=tp3hoay/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=2ZN7Bm3B2nOPPk0nQNBcM0tN+mNNgvfUCgOzta0Nxqs=; b=CVi6th473RXfRKqfclYnkKZzRz
	EXuJYxtIuCv+tzXRlsripULzqBt2ees2EaObayP3y6L3A844hMvrKbBP6WEZBCy6hWkgaxVJUF36G
	HU2qYLz/g4U1VrKOuaDiR7b8w4EgIOTd5W2uTENfx00ClAj1/zvKjd8b0riDWLki8tfs7n1n2/WVF
	T4LYwaUaNAVIrIfy3UKvitYuL3C0ggt+NAyFdnfOYHuWvsBq6r9R6/B8ycOWp4nxJsSLTRUUU347V
	7FPzj22ygu2Y7d4m8BsFShpHzvW52i7OcRunceqUnppfM4J0pluWXgjSiK5m+PrZaGLQ0RN9srWyY
	2Rgf8Bgg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaxXW-00000009VoX-3WEu;
	Tue, 08 Dec 2026 15:55:38 +0000
Received: from mail-m49197.qiye.163.com ([45.254.49.197])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaxXU-00000009Vkv-1bni
	for ath11k@lists.infradead.org;
	Tue, 08 Dec 2026 15:55:37 +0000
Received: from localhost.localdomain (unknown [121.15.210.154])
	by smtp.qiye.163.com (Hmail) with ESMTP id 702ddef7b;
	Tue, 8 Dec 2026 23:55:19 +0800 (GMT+08:00)
From: Juntao Hu <hujt25@mail2.sysu.edu.cn>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: ath11k@lists.infradead.org,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Juntao Hu <hujt25@mail2.sysu.edu.cn>
Subject: [PATCH 0/3] wifi: ath11k: harden WMI_SERVICE_READY_EXT_EVENTID TLV parsing
Date: Tue,  8 Dec 2026 23:55:15 +0800
Message-ID: <20261208155518.34544-1-hujt25@mail2.sysu.edu.cn>
X-Mailer: git-send-email 2.54.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa2565dd3b603a1kunm1e5642b07753
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUtXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaHU0YVh1CQ09ITUpIT05IGFYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKSUpVSk5VSUpLVUpOT1lXWRYaDxIVHRRZQVlLVUtVS1VLWQ
	Y+
DKIM-Signature: a=rsa-sha256;
	b=tp3hoay/tfc4C4X3wzqb8TE0GJnR4BxXrbxmAptTUDdwiBnFw6hj3+UTEI/BGieauiSfwQBp6RrP13cFp6MN1C/gsauREst0pDYC4yaePohUFRyz9rio6GnA3ng8OIXn+f+TnWR5tPqkUIGZO7giwbAOLyXxIjSphbP3xQsVHEk=; s=default; c=relaxed/relaxed; d=mail2.sysu.edu.cn; v=1;
	bh=2ZN7Bm3B2nOPPk0nQNBcM0tN+mNNgvfUCgOzta0Nxqs=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_075536_670899_7C4FA8F4 
X-CRM114-Status: UNSURE (   3.18  )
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
X-Spam-Status: No, score=-14.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series fixes three bounds and NULL-pointer validation bugs in
WMI_SERVICE_READY_EXT_EVENTID parsing in
drivers/net/wireless/ath/ath11k/wmi.c:

1. Validate hw_mode_id against WMI_HOST_HW_MODE_MAX before indexing
   ath11k_hw_mode_pri_map[] (and validate TLV payload length), skipping
   unsupported modes instead of reading out of bounds.
2. Validate that the number of WMI_TAG_HAL_REG_CAPABILITIES_EXT
   elements matches param.num_phy (and validate element length and
   widen phy_idx to u32) before indexing wmi_ext_reg_cap[].
3. Check wmi_mac_phy_caps for NULL and bound hw_idx and phy_idx against
   n_hw_mode_caps and n_mac_phy_caps in
   ath11k_pull_mac_phy_cap_svc_ready_ext(), preventing softirq NULL
   dereference and out-of-bounds reads on reordered or truncated TLVs.

All three patches are independent fixes suitable for stable backporting.

Juntao Hu (3):
  wifi: ath11k: validate hw_mode_id in ath11k_wmi_tlv_hw_mode_caps()
  wifi: ath11k: validate ext_hal_reg_caps count against num_phy
  wifi: ath11k: validate wmi_mac_phy_caps and bounds in service ready
    ext

 drivers/net/wireless/ath/ath11k/wmi.c | 50 ++++++++++++++++++---------
 1 file changed, 33 insertions(+), 17 deletions(-)

-- 
2.34.1


