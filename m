Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68455606A68E
	for <ath11k@archiver.kernel.org>; Fri,  1 Jan 2027 00:20:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JkdORz6Q;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fKqAtwB+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=NvenEw4glLD4kX1qitCxynJuNS8ZG1bH+2QG3OdTNis=; b=JkdORz6Q01nR+lCjOlF90CqCme
	ipVuz3b7n7h0CVC4U3iAqOTRuksAWegiF7IVd3hUNkcukbcWliprPS1If4kIvya+RfkA5U6If2vHa
	oIxuQZOoO0QOuUABdEY/9Zet/8AQ/Odj+TN0IwIIr63+ihXx+KdXkloqjgRUyM6FKwUEOTMC1a2EM
	v5SQMR9+xPvPCQXU6/waulPyA+dXhZ4Ah/atEHjsshPzXFwBtWUYFu93nlJYIC1klvt2timIvwcB/
	N1C4yZdL/fOgu/8oT2uonqnJNX1az0ccD2iTYpm3y5/qARJVhTu5XeadgBAabhN2O/+OzSBYNdCyT
	k9x14gBw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjQNh-00000000jlv-0FM0;
	Fri, 01 Jan 2027 00:20:29 +0000
Received: from mail-wm1-x32b.google.com ([2a00:1450:4864:20::32b])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjQNe-00000000jk3-09h9
	for ath11k@lists.infradead.org;
	Fri, 01 Jan 2027 00:20:27 +0000
Received: by mail-wm1-x32b.google.com with SMTP id 5b1f17b1804b1-4bdb779be7fso54945515e9.1
        for <ath11k@lists.infradead.org>; Thu, 31 Dec 2026 16:20:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798762824; x=1799367624; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=NvenEw4glLD4kX1qitCxynJuNS8ZG1bH+2QG3OdTNis=;
        b=fKqAtwB+ZGo8MzzxB4X2Q9oFPfTWZb6v4pk7iajFqjQBnRMfz+qWoaQerGhpSt7OzV
         4qSJpgdAG4ngcR66qBoiLlnxOSuORKNU/53jCPMN9VsJ1CmXHDxE7gLprkZuiiXR/idl
         VSTP+qgKKmn8pCIOtk4PZcbvE3pCYZIse/i1q5AkmiNYbGLgHqKkb/LISoVurBqSE5s4
         llOQkIVcfiBo/EXtC2OBqFq2mG3g2aP/FQdy1XbmTgQxwkb/gT6OwBEfeARl2W4hNlFI
         0eQlmMbC2aOXPQZbxqH4Uqki1qkigl4sgra9cdxPneBtZucmu3lgq88lPOVFW7lvZMLa
         t6dA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798762824; x=1799367624;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=NvenEw4glLD4kX1qitCxynJuNS8ZG1bH+2QG3OdTNis=;
        b=x3GXUiilAwWXa2u7yiezKUN9A+qVE17oxrQ9Pzi9Er7j1kshawLO89MdpYfS5jHyJE
         T8CQbYXRrTSsPqnxxdeEz/0+Z/B0ojRGFa4fJN/wWwaNbxu0/WlLfSa03deLZOJavUqK
         lxFgkwNnqFnKeJyHpK4OD8T5sMFapBCXWRDG04mesEBZ4cn+PBuJUKosL+jc+CWBM2nH
         Micd8m/WmeDpvbc9PITsj7VsdnRKZyMQgjxHvY+AH1e9CJXDbj7eXudpR6LgxO6VpgiU
         nO/olRXcn13FbwICaInW51cb6DZmjWI+4KkmMUST4Kpn7a9kKfqMP0pDW8zO3SdvHbOu
         MmAA==
X-Forwarded-Encrypted: i=1; AL+hErHBhGfxub8sbK8JDy8+bn5oT6ZvOEUhs3YRJkGHGdgMLM37BH5OQHYE0inCDNQQPa4vGZ2oAg8=@lists.infradead.org
X-Gm-Message-State: AB4q+uFEYw3Mb7iNYWXsxVYx+WS+txUlAFKgLpaF9ZmFmbDC3cNF00UO
	U3mL9ei74N35st7O9vvrrU7k05EpVAucbEtoaagzMBX0fXaW80Hc22Gb
X-Gm-Gg: AZFdTZdxwwNcJb86ilrQUj7x6UzjPKwoQamR24uHbzk4d+OymvRqOfu+KaFEqJTx751
	3jZ2z31zHcBVMxWcdiKoiWulqjHjy3RJiwsgn9z3VuFOBpaurwUvdXDNH9UrLE43AePjPttmz54
	w3F9swbl8sFzEQtmyvkN7CvqR6czw5gyqwKbplpezJclpY3rGLhGL1giGrwKIz4hKQ3VI5jvBZD
	xMQxvvh9XnaeW9UBh/C4S2GyIwKZrsHnkSK1jihj4Ir617+yylqzc3vay2N8rJ0vlR5C+gq76fu
	RVBeRHcbk60jtXTiSF6AN/C96hxN/kChbJJvYTjXuYVkJFAOkzVdO9Kk69WR9ZN5HLMYy7EcJSE
	lFO7+P0jgG7yK/t1viJ//U+ojmmWNBv+dAaBDXgaGMnpTYJYV84/ei+g2BveZYHrTTN9iccBEON
	A1cCDyl/m1U6jfMwMVc63WVFFCjStOsO2tDDU1GqT58SO8iunxHBo4PUdv8sDiao/O343WZ74q2
	XrWdDAdvjk2K4fgEyodO91eh5Mn0y5oVzB3oXTd4m4i+DhOck+3xiy0cQ9mZMrEuU02MusyiLSo
	CLcJ0UHE0+sMleJBIsBLVMrPfmLpZ+drbKo+jg8yMxTOokaka1KNsdYusg==
X-Received: by 2002:a05:600c:e544:b0:4bd:993b:bc0d with SMTP id 5b1f17b1804b1-4bdcf8e87aamr355425235e9.35.1798762823896;
        Thu, 31 Dec 2026 16:20:23 -0800 (PST)
Received: from [192.168.0.13] ([24.133.120.15])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bf47c57cbdsm93255835e9.4.2026.12.31.16.20.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 16:20:23 -0800 (PST)
From: =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
Subject: [PATCH 0/2] wifi: ath11k/ath12k: Fix the tailroom check when
 reassembling RX fragments
Date: Fri, 01 Jan 2027 03:20:17 +0300
Message-Id: <20270101-ath-defrag-tailroom-v1-0-1a5d81b509ec@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQqDMBBA0avIrDuQRLTUq5QuxmTUKdWUSVoE8
 e7GdvkW/2+QWIUTdNUGyl9JEpcCe6nAT7SMjBKKwRnXWldbpDxh4EFpxEzy0hhnvAbja0M31/Y
 NlPKtPMj6u94ff6dP/2SfzxXs+wGxZZ27dwAAAA==
X-Change-ID: 20261231-ath-defrag-tailroom-7d0c30a926b5
To: Jeff Johnson <jjohnson@kernel.org>
Cc: Baochen Qiang <baochen.qiang@oss.qualcomm.com>, 
 linux-wireless@vger.kernel.org, ath11k@lists.infradead.org, 
 ath12k@lists.infradead.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, 
 =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798762822; l=1186;
 i=sariorkunemin@gmail.com; s=20261103; h=from:subject:message-id;
 bh=C16q2Dn5sefRGLZgUL7kgqz+4l+ilCkWV9myWikN47E=;
 b=F0TGfW6SLYTCarKs2ZgEdpJHXWzWctW3ImZDzwsQUaEBHQa20WpP7l+A2ZKLOSPotq6NYNlVr
 Jafo6Qrwf7+D0dCElaRX/fqlaQzEjfYmJsDquBAgp6nmqpvfYsUcyiE
X-Developer-Key: i=sariorkunemin@gmail.com; a=ed25519;
 pk=MJ3Y3somkGDQVAXOSR189QAqWOcfzYCRkL1cSQgJXnE=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261231_162026_092813_D860B1C8 
X-CRM114-Status: UNSURE (   7.22  )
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Both drivers carry the same defragmentation code, and both compute the
room needed for the appended fragments with an extra DP_RX_BUFFER_SIZE
that isn't there, so a fragmented MSDU whose later fragments don't fit
in the first RX buffer's tailroom (about 2 KB with a short first
fragment) can end in skb_over_panic(); above the old threshold the
expansion is still too small.

The arithmetic is from reading the code; I have no ath11k/ath12k
hardware and didn't run a reproducer, so I couldn't confirm which frame
sizes the REO exception path hands over in practice.

Based on current mainline (f69035c81d). Build-tested with LLVM=1 W=1 on
x86_64.

---
Orkun Emin Sarı (2):
      wifi: ath11k: Fix the tailroom check when reassembling RX fragments
      wifi: ath12k: Fix the tailroom check when reassembling RX fragments

 drivers/net/wireless/ath/ath11k/dp_rx.c       | 3 ++-
 drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c | 3 ++-
 2 files changed, 4 insertions(+), 2 deletions(-)
---
base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
change-id: 20261231-ath-defrag-tailroom-7d0c30a926b5

Best regards,
--  
Orkun Emin Sarı <sariorkunemin@gmail.com>


