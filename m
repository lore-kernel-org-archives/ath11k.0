Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF184606A31F
	for <ath11k@archiver.kernel.org>; Mon, 28 Dec 2026 15:56:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cwhv/K6K;
	dkim=pass (1024-bit key) header.d=bowers1.com header.i=@bowers1.com header.a=rsa-sha256 header.s=google header.b=GQdX1hOr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:MIME-Version:Reply-To:Content-Transfer-Encoding:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=AuVH3tMP2w4ZsW6m51xw6TD3dBF9Cf7+TPFMMV/BsjY=; b=cwhv/K6KbSQ4UOQCfVeQ0FEx09
	+M/SQpfuFQn8h/ss87h5oaHgBTmLTI2Al0bC8YjE3yYkpLsC6n0XFDdJqxcensFFEjgevHhgyG4OO
	NLy2TT+lUa62AF5p+/JtJy9qSUuxbo2AUbxstHGyCWEigJdcHjkKim0cuKNM3K4U7xvZJhjj894pU
	BW+6q9Z7ZwzBLnhWahgDr328/PLsBOL9cxuURf6jUvplIKgtvTR9rPzlRakrL88KVWb3aH32b2Ra8
	+kIEKJlbjQkuskpIAReP9Tr06/PDoLIuH/TIttIOePiH5Fi6vKRnBr4PfX23oI7tYBGYIL8syLzgF
	3b0IdFeA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiD5C-00000002XHN-2wsL;
	Mon, 28 Dec 2026 15:56:22 +0000
Received: from mail-ua1-x92a.google.com ([2607:f8b0:4864:20::92a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiD59-00000002XGy-38v2
	for ath11k@lists.infradead.org;
	Mon, 28 Dec 2026 15:56:21 +0000
Received: by mail-ua1-x92a.google.com with SMTP id a1e0cc1a2514c-9a3adc7b548so2462658241.1
        for <ath11k@lists.infradead.org>; Mon, 28 Dec 2026 07:56:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798473378; cv=none;
        d=google.com; s=arc-20260327;
        b=qTitWlqQ5JH2SbwIxnIyp34qNSA7IJ1uFhQuGwVIeIYjYEkG6FJcaaionk4VyKOGwx
         ls3kH3ZLLuRhOXm+b/m6h/34BjKMRF5AmI6ztbi3JeLsFm733EzbYBydMtBAzOzo2mxu
         lJTEJmS9D+5HRZVXnHeCaeTzWX/7eW00k7q+QQpUSGOGiHIJNW1kuap116BWApO8gLz8
         zXYNyVjBR/dKSUcBC03meU1vaFslcSZr7uTAlfabBu2o/drV2sLz569YM8uxxvkendHt
         wV0QL9XujZSuO6V4Wd6xT8oiFAE0oxtkep2Bs8F8x7PZmwKBCC0EBXAxY2ZT7ggJFE4O
         KJow==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=AuVH3tMP2w4ZsW6m51xw6TD3dBF9Cf7+TPFMMV/BsjY=;
        fh=IZCn/tqAVKrAKnLw+QxZoAkiROJXIHfdwgTlSYh/vEQ=;
        b=iBOLFBdE0D/M2nP20MUXZg3jYm7FzTa6b9BnXEIVCgAzVpTLAZKeA0xsC91x4+lZRO
         1Hfb+H7bhaJMjblcOu3vWWYELPzT4VWWzjANPO8g7DheuV7ZqfmbD9Pjf0W3DVkbtvEt
         ZevbEIN1qlPmppdvWMs0dugbp9YML9P/v9RqncJDUSYvV76fOULKCuwEIX3fUVp7WFYk
         /r47oxGqqsmlk2+S9Dci9Rlnb9ieL/Tlm6SoinXvzgXYmmZ1iKzRxarZODDRLjHCzeXt
         o1wom2wwPjD6peA6OW1EwIWRytqnwKMUWL9fgOYtReVe3rmjIASYw4Kk3ODlBQcg5Qfy
         XfxQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bowers1.com; s=google; t=1798473378; x=1799078178; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AuVH3tMP2w4ZsW6m51xw6TD3dBF9Cf7+TPFMMV/BsjY=;
        b=GQdX1hOrmS3MJLh9HhOnsf5AibypD+mX24UrvbxWoKoKNVL0ydDoU8dNZXRLjF+yqo
         RogH0512qDIwR6JqEKPDua2w4AHQeA343qhYidYkWZcbKuZd4rtI0UFymisdf6txsuzK
         Pm/DhWGsvqN9mVMqNDF2HLkKHIWNXr95CsIvQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798473378; x=1799078178;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=AuVH3tMP2w4ZsW6m51xw6TD3dBF9Cf7+TPFMMV/BsjY=;
        b=qHYZNQs1bbxr4fxRXzL8nqL2J9IYDpYGh34LiCktdoM/zqwpK80YQxAI9vKWN8zMHR
         l0+20i3tJw2eF2seAVLmNL5VtU2/mbRmgPxX6G7/toHZMWOLyyPPEhpk5htzneXb2T5/
         ZBYk1pYjrjbM0My8vhbChZJsUDA5eQwMy6mCmAKuu1HaQD/VOHM8qGz/SLz96xvN5sz6
         4K9IpAaM1ynIF8C/QtsWdCGcJok9cjMhe6n9QK/eLHBju2GVU//jK68gtvFOEoOUeonm
         iJCnzOPvxhTRbBcwrlbeRHwN5kd0PYHPRxJeczPATVzWF+nGAIk8EFHyycb6H/TLYB3f
         RZqw==
X-Gm-Message-State: AB4q+uFRm18gDu9JdkI0t3TMf+BS/ipEmQwQmak6SjjHxSZIQRNCRjr8
	zKx4zv3mfkItDHRnP7w8LnJbEbeS+cRvSJnZy5NmLkC5zyds7BHL8SSZXgqtf7l0KBOytJb/Tm3
	YssJqQzpFYW8xFA0bCPcDbmjBf1j3mE3zPq/3aLktssCoS1JhBiRVBn5Z8Q==
X-Gm-Gg: AZFdTZfBYt9nziHF3pU7lrmONLLsLvbXK+bW5gM2zl+zTbZ1r2RaeFzR6sTleRuo9x/
	akfs020d5I3PcjQnJAHrlQ4WVoxs04QkzOuhxFK6tMAhKNNTdvOTQ/PnZ+qmXM69/wPGGELr8rd
	729NYk15kyGjbuvNn617KOwIka/aOP/W2f7fLHS6hpIkFgeeyVOL7ZuvZeRFb2qO1dWMrnps4IP
	e5suZ3vs6XUGtBswzD1ZlgDVCYAm5LSfperJAGEbXkg5mGzbXLUyVxhMh42ekAuV09KkCQOVJgq
	SdkfQ14cJPTDqUmnAd6+9XO4oGAasvodFgiKG6ZdELStNPvVwmeRkJtWeYtu91mmG5Tgx58stoR
	BQ7zRMetxwyRztffSsVcVTYj+uVElNGGzQ7Wy3Bre/zvKywzxT9gyIJyzPi5JtTuMfmU+sNjSeZ
	NTNSLb7WoqhR2vNZSMl6gCbVvBZFmuFIwSwTEOXmFyBuY=
X-Received: by 2002:a05:6122:4907:b0:5f1:d47f:4e3 with SMTP id
 71dfb90a1353d-5f1f4bdee4fmr6796417e0c.11.1798473377750; Mon, 28 Dec 2026
 07:56:17 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Gary Bowers <gary@bowers1.com>
Date: Mon, 28 Dec 2026 15:56:04 +0000
X-Gm-Features: Aa3M54oSwl6TSGBsI2ZyK_pT8tVQ5xji_m9l5ho6-1Z8ubgu9Uun0t-GFOHUYgc
Message-ID: <CANx==Fxp5oY3BW6vZK7rNxeCh37OG2WKgHUof7kcO9YHA6=2tw@mail.gmail.com>
Subject: Re: [REGRESSION] ath11k: WCN6855 hw2.1 fails to start (-110) with
 linux-firmware 20261224
To: jjohnson@qti.qualcomm.com
Cc: ath11k@lists.infradead.org, linux-firmware@kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Bad-Reply: 'Re:' in Subject but no References or In-Reply-To headers
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_075619_823772_5392C000 
X-CRM114-Status: UNSURE (   5.36  )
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Jeff,

I see the same failure on a ThinkPad T14s Gen 4 (AMD): QCNFA765,
17cb:1103, subsystem 17aa:9309, wcn6855 hw2.1, Linux 6.18.71.

It fails with the 20261224 firmware (amss.bin 3.6510.45). Going back
to 20261124 (3.6510.41) and powering off fully fixes it on the same
kernel.

I've opened a merge request to revert d2f64daf until there is a fixed
build: https://gitlab.com/kernel-firmware/linux-firmware/-/merge_requests/1485

3.6510.45 was meant to fix a firmware selection issue on the P14s Gen
5, so the revert may bring that back.
Could you ack the revert, or would you rather replace it with a fixed
build? I'm happy to test one.

Other reports: https://bugzilla.kernel.org/show_bug.cgi?id=222492

Regards,
Gary

