Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796324726;
	b=steHo7Wo4v9cDQFSf82qGuAVxR42kzWzqAwYsIHVuHgnzEZ8X8BSa/QG8y1IWRsbRD7v
	 b1Pyhtel6SZibycHz9SQHlPMVMEvwBzbORwq8izLnDDswcvCb29LnFZ+Ym68belV0b21y
	 hq08taf8ZSWO1ObkV1Fv0Fna5K9yvLUrmiP4wyBVqfPipWCTLT/3FKI9YtsbW//LqM2Wp
	 U0UNNuqh1fjIgn8ZqVHcdythhZdy5uuGrblv+1oUnfXopgejgY8TTtaVvPe/5lBdzJOyk
	 2UHbS2snozpFrBm6nfbuCKwSC4MDW7Oq8Ne/I25534I0iGsymi4l1+UyCqM1xrEmTPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796324726;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=XPIbIFPyUimExsTVlChQi0PFyV6e3M1wekwVRM5ngYo=;
	b=2lfQ1XbeTY6DTP2sn0Yz5AF/ek8DOWd0IAyTQ+KvWlUxuxZGvnje3t9uYcw4Dde2rGe/
	 ixAn206PjiP+j2dUlvZPtQCDFPzdQzLPN/b4AjjHNpr34gA5PCHdisdppmzk2FxvSwtsL
	 XcV4WEimXrlsmqC55hYz1u72Po7jMXIlXprc18VWt+CLi5JzXV9pWcPEXslvgZqgnPcJD
	 rIdVHvoLJsj736CWPnH5gaZ9iVeYjZBbmGEIjgs7IiVi+MhW6fSTdA+3iA9fXuTZzKAZa
	 iNDuuYYz6zvpHatRRS8duESSk9fU957whE2Ib1mqVXnXHG4cqsNNJHCfilwxiQl6Q5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b="YA/DIZ0i";
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B782D606A32D;
	Thu,  3 Dec 2026 19:05:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B782D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=YA/DIZ0i
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id EC5991477;
	Thu,  3 Dec 2026 11:05:20 -0800 (PST)
Received: from ewhatever.cambridge.arm.com (ewhatever.cambridge.arm.com [10.2.197.99])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id D18F33F632;
	Thu,  3 Dec 2026 11:05:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796324723; bh=8sTTV+sY4idcEJXIHovMSiEYqJNZjdxrgOm918pRgHM=;
	h=From:To:Cc:Subject:Date:From;
	b=YA/DIZ0i5vq4ESzOEHhCDlCnsUlI3fUoGVZurplkuEcqzq+43pJ2QgS0XWGZt7jrF
	 lcIMS3HhpBnVm5C9205cZP5KKnmRfPbz8ZuU6Mg/HZWag+gIldNIqJcYYfOBZnMnBQ
	 GOKGfgh3E1gLFo5HRWfhtb+DC/k7AIQJ7V/3PGjU=
From: Suzuki K Poulose <suzuki.poulose@arm.com>
To: linux-arm-kernel@lists.infradead.org
Cc: linux-kernel@vger.kernel.org,
	catalin.marinas@arm.com,
	will@kernel.org,
	sudeep.holla@arm.com,
	maz@kernel.org,
	steven.price@arm.com,
	aneesh.kumar@kernel.org,
	gshan@redhat.com,
	jonathan.cameron@oss.qualcomm.com,
	kvmarm@lists.linux.dev,
	oupton@kernel.org,
	linux-coco@lists.linux.dev,
	alpergun@google.com,
	sdonthineni@nvidia.com,
	lpieralisi@kernel.org,
	Suzuki K Poulose <suzuki.poulose@arm.com>
Subject: [PATCH 0/1] firmware: arm_rmm: Delay RMM activation
Date: Thu,  3 Dec 2026 19:04:59 +0000
Message-ID: <20261203190500.429721-1-suzuki.poulose@arm.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Right now, we configure and activate the RMM at boot. This is not ideal
if there are no users for it (e.g, KVM is not enabled in CCA mode with
kvm-arm.mode=rmm). This disables useful features, like kexec reboot and
hibernation. Delay the RMM activation and leave it to a user (KVM or
PCI TSM which may use RMM as the TSM for IDE setup) as discussed in
[0]

A branch is made available at [0] which show cases how this will be
consumed by the KVM CCA driver support, based on cca-host-mm/v5 [1]

[0] https://lore.kernel.org/all/atj7A1CV4paW3htS@arm.com
[1] git@git.gitlab.arm.com:linux-arm/linux-cca.git cca/cca-host/fw_rmm/delayed-activation/integration
[2] https://lore.kernel.org/all/20261130142534.219108-1-steven.price@arm.com

Suzuki K Poulose (1):
  firmware: arm_rmm: Delay RMM activation

 drivers/firmware/arm_rmm/rmi.c | 68 ++++++++++++++++++++++++++--------
 include/linux/arm-rmi-cmds.h   |  1 +
 2 files changed, 54 insertions(+), 15 deletions(-)

-- 
2.43.0

