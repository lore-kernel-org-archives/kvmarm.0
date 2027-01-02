Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798860189;
	b=Vtunfv+0QWkD7/I/g7Gzx5bk40ePOUgjW6y66OYv85Pacl7oF5N+EVmlLRyCvzSeBXNT
	 DXVeKiagzy/vsHOy9Wd2uXD/HDw50ngy8nxGX3pWRlIl5rQ9BSV+St5blD8zjJC3m08eI
	 pCYVT1j+uGzWx47rUGRzIwhS5hDA4vIjctCtoPQy4H/QCkK0sI40XmjSghgvNF7XeyumD
	 8xhWc5Unqjtc85U514/MDo2BM0kKladuzXTHLdvZ4GxC/d8968dgUukxjii2TTPT9Qpqp
	 jzRSo1XkiZzhQslSUB4DFRRCBSAcIs6ron8OMKvSHy9Z67UdBb5wdnAbVKbH8weZD3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798860189;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=IC09q0bmlbbwdT0eMPLTWXqkD3QQBNJZWn7bG76JqDM=;
	b=0uGY1VUHGD2Ajzny5X4I5N20CUoQc6kLp5C4cbaYPJSWH9z2zA/7AqcJmRHIYqR/gGhY
	 LDFmWzA4/wTkULvXviLojMSOTYMsGtiA9X/DitV3Tz3H1I4Q2Zmi8rRi4LBOOOLSW0r3g
	 x8Pr5sbbAri1KXb1QsG9Pgvd5O07Uvn2728wsCvsn4ImjAJ36GVw2hRVPbsjnRvjjWh9e
	 RFXfv3KD3Fh3GXgr8ItmpuDqT9LvxAnRuco/kaSoxsq5pd00JtQqnnkmrCkHp+mhtWkdx
	 qPRh5akbl54Oy2JbZtUiYvkwAA0My1cmBIpwyjD0smWoHnrN+m73+2cMpUhzr86bdxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=K0Tax+Uy;
	arc=none smtp.remote-ip=198.175.65.20
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82B40606A31F;
	Sat,  2 Jan 2027 03:23:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82B40606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=K0Tax+Uy
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798860189; x=1830396189;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=IC09q0bmlbbwdT0eMPLTWXqkD3QQBNJZWn7bG76JqDM=;
  b=K0Tax+Uyd+URcmAqoHR+iqH1aUz442xjAGORpkkBUqUt6pUNS49VZgXk
   Efgs4ha33L8fU6s2VPY+5iUuM01tso2z/UkIduqozxIRpuepiD9/ZpfYb
   rMQV4EW2pC3UOL3/8ivP+i9QVuJPv5IR5uNj9kwbYHk+GjkNbsvbJjyRl
   p4UD91riyuo48njAhxpnmsvCSRfR3BcpEPFc5JJiukL4iEeoazAJ6zKEb
   IHvrtw4ACohsFKjNNVH55SyIntDvJqNQeHiIsUJyp9liUGQAUMn/RZl5R
   dPAY5q3B+ayuYHkr3pA/XMq6PukIzl4iKmyDWC2HC9l2/JeRCjkcfIukc
   g==;
X-CSE-ConnectionGUID: Vlabcz6ESPmoeQBEwGg14A==
X-CSE-MsgGUID: Qtjj/KC/TjyX0xF6BogwzA==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7738387"
X-IronPort-AV: E=Sophos;i="6.29,141,1794902400"; 
   d="scan'208";a="7738387"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
  by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Jan 2027 19:23:08 -0800
X-CSE-ConnectionGUID: /4UMTlLhSHqO9mh3MP6/6Q==
X-CSE-MsgGUID: Q1d/j+SKTf+73hxohTK7Sg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,141,1794902400"; 
   d="scan'208";a="19028131"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by orviesa009.jf.intel.com with ESMTP; 01 Jan 2027 19:23:02 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjphr-00000000183-21E6;
	Sat, 02 Jan 2027 03:22:59 +0000
Date: Sat, 2 Jan 2027 04:22:43 +0100
From: kernel test robot <lkp@intel.com>
To: Hongyu Xie <xiehongyu1@kylinos.cn>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>, Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Thomas Gleixner <tglx@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: oe-kbuild-all@lists.linux.dev,
	Linux Memory Management List <linux-mm@kvack.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>, Kees Cook <kees@kernel.org>,
	Arnd Bergmann <arnd@arndb.de>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>, Juergen Gross <jgross@suse.com>,
	Tony Luck <tony.luck@intel.com>,
	"Guilherme G . Piccoli" <gpiccoli@igalia.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-watchdog@vger.kernel.org, kvmarm@lists.linux.dev,
	virtualization@lists.linux.dev, linux-perf-users@vger.kernel.org,
	linux-doc@vger.kernel.org
Subject: Re: [PATCH v4 6/7] watchdog: add cross-CPU idle diagnostics and
 nohz_full heartbeat monitor
Message-ID: <20270102041214.5k9PbMXI-lkp@intel.com>
References: <20261229063607.31193-7-xiehongyu1@kylinos.cn>
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261229063607.31193-7-xiehongyu1@kylinos.cn>

Hi Hongyu,

kernel test robot noticed the following build warnings:

[auto build test WARNING on linus/master]
[also build test WARNING on next-20261229]
[cannot apply to groeck-staging/hwmon groeck-staging/hwmon-next groeck-staging/watchdog groeck-staging/watchdog-next arm64/for-next/core v7.4]
[If your patch is applied to the wrong git tree, kindly drop us a note.
And when submitting patch, we suggest to use '--base' as documented in
https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/Hongyu-Xie/watchdog-add-touch-budget-limit-to-detect-touch_nmi_watchdog-livelocks/20261229-143601
base:   linus/master
patch link:    https://lore.kernel.org/r/20261229063607.31193-7-xiehongyu1%40kylinos.cn
patch subject: [PATCH v4 6/7] watchdog: add cross-CPU idle diagnostics and nohz_full heartbeat monitor
config: powerpc-randconfig-r2100-20261231 (https://download.01.org/0day-ci/archive/20270102/20270102041214.5k9PbMXI-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 6fb355030bceb5b8d6740700b9202e2f3864d9a0)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20270102041214.5k9PbMXI-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> kernel/watchdog.c:562:1-20: watchdog_nohz_arm_mon_locked() asserts &watchdog_nohz_mask_lock is held but lacks __must_hold(&watchdog_nohz_mask_lock) or __must_hold_shared(&watchdog_nohz_mask_lock)

vim +562 kernel/watchdog.c

   559	
   560	static void watchdog_nohz_arm_mon_locked(void)
   561	{
 > 562		lockdep_assert_held(&watchdog_nohz_mask_lock);
   563	
   564		if (watchdog_nohz_mon_armed)
   565			return;
   566	
   567		/*
   568		 * Queue onto the unbound system_dfl_long_wq so monitoring respects
   569		 * HK_TYPE_DOMAIN (isolcpus=domain and dynamic cpuset isolation) and
   570		 * cannot be starved if a monitored CPU stops preempting kworkers.
   571		 * The work item re-arms the unpinned global timer via mod_timer()
   572		 * from a housekeeping CPU.
   573		 */
   574		watchdog_nohz_mon_armed = true;
   575		queue_work(system_dfl_long_wq, &watchdog_nohz_mon_work);
   576	}
   577	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
