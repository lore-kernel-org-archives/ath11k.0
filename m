Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B013606A32D
	for <ath11k@archiver.kernel.org>; Sat, 19 Dec 2026 02:17:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oCVvIHvA;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Bqu1+D5K;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LZLi62JB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=mSckoYsQC+5BAB/GNK+u+Ehg8cfG/Xg6z6hrv76LuvA=; b=oCVvIHvAPvtLAy
	QV/9BFPhT3m3NM5vfYOeoEHys/D9JXxfEF1Qg6PEVSeG1t3xFh5pC0NzmevxD+pI1s3oigBDHiZAl
	kVufyLajq4x6forXVdgSuhWjPLIzljmhNjPpweQtmUP1qlGTSKcmS+18SUTrLQsp9UIBJnuxwurFF
	a3DvnsdsxyIt8UP58hakDTmdyYAjKJhDwPsoXWI+a6JDXo781c7vrZQ5SLh+hz2hTM65Y7DVzielB
	2TKsuuatHfy/IbLqn9t9rTAG1TMgQJ2jLEE6XC3Xly307OYukgR2oMXYL/JLoAmsLCaBckEwpXZPe
	hb9MWOl4Vx6Q6iUOfXeg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xek19-00000003wBj-35pL;
	Sat, 19 Dec 2026 02:17:54 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xek0Y-00000003vlV-3vTt
	for ath11k@lists.infradead.org;
	Sat, 19 Dec 2026 02:17:30 +0000
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BINQsjY012833
	for <ath11k@lists.infradead.org>; Sat, 19 Dec 2026 02:17:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	mSckoYsQC+5BAB/GNK+u+Ehg8cfG/Xg6z6hrv76LuvA=; b=Bqu1+D5KJTAw5cnd
	HI6wp8JAL1CXjNROX0l8IHSTSApwTyKooCzh3PJGXpaaqYkpLxFWNo35Nwmj27uT
	oIhp/AAwY8hm80f4k6qDPl962KPz4MMKs4n32zGVTGaP3yk5Ga7yE/HL/aDMwR8C
	dhbOVFckbe4njyX+q7AmEBKBnBM1qOO/m63w+eELwKkE4zYXq7EzBV/yP1JyGDs/
	Ydi6DB+jgAgWenQFk9GEQEme/40LsW0MWkgtlbAX6R/qgtANocSoIzqipMii3Xb/
	cM9a3IrcpB/IwDu89bGozrqZG62IaJdpqwo4ZX+J39++KX45QksJzPdtF0Q7n4pV
	ivJaZg==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn8hf1pbm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath11k@lists.infradead.org>; Sat, 19 Dec 2026 02:17:13 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f08491d837so17268635ad.0
        for <ath11k@lists.infradead.org>; Fri, 18 Dec 2026 18:17:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797646633; x=1798251433; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mSckoYsQC+5BAB/GNK+u+Ehg8cfG/Xg6z6hrv76LuvA=;
        b=LZLi62JB1zqGwp6xKAXl/OzsWtijDd5wXsU2uTbHcuZAJn32zGIAAsNSEpjcekZbXg
         3UwEDvjkr6qwtZGivfRjzLt2TncvJ3JzNcVJLBmVqSHbZPddEEm+I3Q9LWPJsJhOGxEj
         hZqL9tNXXjpNstjYJKCCTzNFlNroP0iiXNwE05PhdhIrWOlV9GZNSMbFuwc6rH8nGbOQ
         R6+PKfOYTm5DmTQ4ISSQX/XLaEecCz+CeFJ2tg7H9Guosyv4gPM14eIVSw/TiNuQQIhs
         BlIuw6OxZ2ibvEd9cjISTIbmlRiFHyqzZzuIu8oV+HIb+rCmaxmjsZD+IPcI1sb478QS
         H8BQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797646633; x=1798251433;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mSckoYsQC+5BAB/GNK+u+Ehg8cfG/Xg6z6hrv76LuvA=;
        b=xQqOzKQVa/mUuU1UM7CipdcWYXIXnRPMZDANIFdPHCoXhokDduBOPvzpNbpS4rhQfi
         T2OkYR8QsH7ccbXJN8Hg77B83/B0xzjvYrcQOXmzjPBkKR3dxJRqUmiwTUZ5UsoAV3oV
         OPsDE12mthkI0meo25ecZDVY4afgjcWX4uSZp+TZgkb1jXau6PRZBc50eDV6DeiYad+a
         SmakiCvaMcuEs+3ppf6a3RFHlUHMBW2AHZpnLEyK1EfAtY2ZWosDwj8hDno3Jje7edD+
         aMQhVEqXk4S4OZqU8qs2gK0uBrLxWN7lSbkjbFDe0dtQiMjwCYQLgfdvUmttkBJQzrd1
         gqGQ==
X-Forwarded-Encrypted: i=1; AL+hErFVuj7dvw6oOrZcdE89cZWmscGujudZTuUl7jjiByJxylXVFWvISWAVUy+wmWImdQUKwu9tsQI=@lists.infradead.org
X-Gm-Message-State: AB4q+uHVh/ec9B5YyUKFd/RkGH5iX9IBBiCW1fRyXc4JJh/npRmIJTkC
	deEOijQAr4R7ztZgRVsQce5pYU14rFrFRwdMjnt95GdHHH9RlyC+tEqc87EKr1lCRhnSZOcVJRi
	hcU7IvbEC2fSEbS+k3XSqSCWiH+9GzQwx67+ighUH4GO92ka+dopGg3xzCXPamY8Z
X-Gm-Gg: AZFdTZfZDD451x+7mdQVWTodiIp2mgtqTn0v56DtIsIM9yl6LF8nS0tQEGQZ6NLfebx
	32bZkhDACrtpGGvdrsjRw2DWKS6T06mk9x9VYyGrGMuwqjkfN/XR99VyKPUnDnOh+yH/BoDXvFz
	rxFnF+gh7HCAHp6EDHPAMPkrPGOFmDkY5UH5aC++W/tZjW5Dp9VG3aM2+Xgex3MJ0mQMQ0XgUXI
	LmtAEixSD7ava3MFI/uUZWj/CXqEe5uNLVVELSdXDKXHCys7+ewGycNDXuz+GjYoVMvP7jTBV9j
	eZ9o3NOKs0PZYbYF9t7z51T0tv75MQQQop1f3kspWZAcHZC1Z5yDLpq0P7i7EZI3GS2WF5Exksm
	JPyrMhBaqsfZP72alMvTGWtclOD/BDjXf4qrZKn1t05aaZvyecX8KC5/jLLUb2l3EM0ODVfhqSV
	7WoemDrYr+UUsc5O/VHhE=
X-Received: by 2002:a17:902:f787:b0:2f5:4c9e:8f29 with SMTP id d9443c01a7336-2f58ccd6031mr2677275ad.41.1797646632615;
        Fri, 18 Dec 2026 18:17:12 -0800 (PST)
X-Received: by 2002:a17:902:f787:b0:2f5:4c9e:8f29 with SMTP id d9443c01a7336-2f58ccd6031mr2676975ad.41.1797646632151;
        Fri, 18 Dec 2026 18:17:12 -0800 (PST)
Received: from hu-krichai-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a21241csm2168285ad.20.2026.12.18.18.17.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 18:17:11 -0800 (PST)
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 07:46:04 +0530
Subject: [PATCH v7 8/8] PCI: qcom: Enable ASPM disabling during link
 retraining
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261219-bwscale-v7-8-060f9fa00d66@oss.qualcomm.com>
References: <20261219-bwscale-v7-0-060f9fa00d66@oss.qualcomm.com>
In-Reply-To: <20261219-bwscale-v7-0-060f9fa00d66@oss.qualcomm.com>
To: Bjorn Helgaas <bhelgaas@google.com>,
        =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
        Jingoo Han <jingoohan1@gmail.com>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        Rob Herring <robh@kernel.org>, Jeff Johnson <jjohnson@kernel.org>,
        Bartosz Golaszewski <brgl@bgdev.pl>,
        Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
        Manivannan Sadhasivam <mani@kernel.org>,
        =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>
Cc: linux-pci@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, mhi@lists.linux.dev,
        linux-wireless@vger.kernel.org, ath11k@lists.infradead.org,
        ath12k@lists.infradead.org, qiang.yu@oss.qualcomm.com,
        Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797646572; l=1054;
 i=krishna.chundru@oss.qualcomm.com; s=20230907; h=from:subject:message-id;
 bh=i67JJonpgwfnxwDe7I+MDq9tUPpBUXXs5wrlDi9wsFQ=;
 b=YKAim5Zxr8AbRjqm5P54zO9n4+KcugyhTVS7FyNkinMqNzBDoaiGGAGLCwVNZfW4XMZ6yMLJ0
 475RZ+LzOwdCiq6qBc1eyglcZqZbIzGUDZLByFeg+5mUputFzoogS6c
X-Developer-Key: i=krishna.chundru@oss.qualcomm.com; a=ed25519;
 pk=10CL2pdAKFyzyOHbfSWHCD0X0my7CXxj8gJScmn1FAg=
X-Authority-Analysis: v=2.4 cv=J7Q/fwnS c=1 sm=1 tr=0 ts=6b25e929 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=HRYS-n0XVFqaSR6kwB0A:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDAwOCBTYWx0ZWRfX4KvLRBdQY3lg
 TKi7o0a/PrYuJCG/fnMcqayvhG6g6yCm5PpoO6AtsXN+2ddW6oTU3WYtVQIru9bVN10n0VYYMx9
 r029891wgQCXp7Dk+FTeTby9dyosLTs=
X-Proofpoint-ORIG-GUID: -vFI4zTmtSSz2K0I_XvetFgzWiIudcoG
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDAwOCBTYWx0ZWRfX4olM2lR9syTW
 xJyD3skVvwLfba+MVSBTeuyOo9r8TvO+Tl9RLia9nivfVF72owIiGY2YoCVjFCiGlNWgJHfi6Ch
 5G/6arElMm+g4vc+FKAQA7K37PcjJK28Mrxwqzge/lAjx2S9J5dyV7ndEPh6Bfvo2S0wYuPQK22
 +gIha0X3l9lYtOiOYQ25QA7GFLcjGX/NeQR4dYYjM9k5s9iD4SLp5ZELCAnLmFM8sw9a374Y/UT
 31+WlGnmfFTA83FBB51NKDdeSukgexToSHSrPsHx5l7ENgpfz7dw/Uv0J7UaSZJ3WbbGVFbZaBd
 XAd8a+rkIaO3ofJqAI5+VEth3QHkjhjJiKHtHj9XIj7d1C4Aww+OQyUOV2hLfXIZ7lk2UCOtnqC
 Vy80W5lcXm/Ta7+MTzzPymzrHTTtiW1RjDVPij+WMh+4c3y+OFfeCyWXa26yIFlHdp+ieWBhO6+
 wB6tPCeVh8QcoKddmHA==
X-Proofpoint-GUID: -vFI4zTmtSSz2K0I_XvetFgzWiIudcoG
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_06,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 suspectscore=0 adultscore=0 clxscore=1015
 malwarescore=0 bulkscore=0 lowpriorityscore=0 impostorscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190008
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_181721_086634_3E8C2B6E 
X-CRM114-Status: GOOD (  12.36  )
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
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Some Qualcomm PCIe controllers have an erratum that requires ASPM to be
disabled while the link is being retrained, otherwise the link state
transitions during bandwidth scaling can fail. Future targets fix this in
hardware and will not set the flag.

Set the disable_aspm_for_retrain flag in qcom_pcie_host_init() so that
the PCI core disables ASPM around link retraining.

Signed-off-by: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
---
 drivers/pci/controller/dwc/pcie-qcom.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/pci/controller/dwc/pcie-qcom.c b/drivers/pci/controller/dwc/pcie-qcom.c
index 3b30e483874d..43b91c9e0adb 100644
--- a/drivers/pci/controller/dwc/pcie-qcom.c
+++ b/drivers/pci/controller/dwc/pcie-qcom.c
@@ -1522,6 +1522,8 @@ static int qcom_pcie_host_init(struct dw_pcie_rp *pp)
 
 	qcom_pcie_perst_deassert(pcie);
 
+	pp->bridge->disable_aspm_for_retrain = true;
+
 	if (pcie->cfg->ops->config_sid) {
 		ret = pcie->cfg->ops->config_sid(pcie);
 		if (ret)

-- 
2.34.1


